From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evolution-ews: Crashes in GNOME
Date: Thu, 07 Oct 2021 10:49:28 +0000
Message-ID: <140853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140853
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Starting Evolution in GNOME with:
- Exhange Web Services plugin `evolution-ews` enabled and
- Exhange account added,

results in crash of the calendar (`.evolution-cale`) leading to other components to fail or "crash" as reported by gnome shell:

```
Oct 07 10:35:15 nixos .evolution-cale[95916]: Settings schema 'org.gnome.evolution.calendar' is not installed
Oct 07 10:35:16 nixos systemd-coredump[96849]: Process 95916 (.evolution-cale) of user 1000 dumped core.
Oct 07 10:35:16 nixos systemd[95752]: evolution-calendar-factory.service: Main process exited, code=killed, status=5/TRAP
Oct 07 10:35:16 nixos systemd[95752]: evolution-calendar-factory.service: Failed with result 'signal'.
Oct 07 10:35:16 nixos .gnome-shell-ca[95866]: The calendar backend for 'Personal' has crashed.
Oct 07 10:35:16 nixos .gnome-shell-ca[95866]: The calendar backend for 'Birthdays & Anniversaries' has crashed.
Oct 07 10:35:16 nixos .gnome-shell-ca[95866]: The calendar backend for 'Calendar' has crashed.
```

I'm not sure what is going on and have tried various configuration combinations.

### Steps To Reproduce

I created a fresh test-user (see also config below) and did the following:

1. Start GNOME and Evolution
2. Add an Exchange Web Services account
3. _crash_ (although the main evolution process remains multiple components have failed or crashed)

**edit**
Previously I observed that it crashed without `evolution-ews`, but that was a faulty conclusion based on that I removed plugin, but tested with same user account that was previously set up with an Exchange account (so there was some stored state).

### Expected behavior

To not crash.

### Additional context

`evolution` without `evolution-ews` works and also do not produce warning

> Settings schema 'org.gnome.evolution.calendar' is not installed

"Minimized" NixOS config where I also tested
- With and without `programs.dconf.enable = true;`
- With and without `services.gnome.evolution-data-server.enable = true; `
- With and without `evolution-ews ` plugin
```
{ config, pkgs, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Berlin";
  networking.useDHCP = false;
  networking.interfaces.wlp0s20f3.useDHCP = true;
  services.chrony.enable = true;

  services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  sound.enable = true;
  hardware.pulseaudio.enable = true;
  services.xserver.libinput.enable = true;

  users.users.test = {
    isNormalUser = true;
    extraGroups = [ "networkmanager" ];
  };

  environment.systemPackages = with pkgs; [
    vim
    wget
    firefox
  ];

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # Email
  programs.evolution = {
    enable = true;
    plugins = [ pkgs.evolution-ews ];
  };

  # I've tested with and without EDS
  # services.gnome.evolution-data-server.enable = true; 
  
  # Needed by GNOME apps? I've tested with and without dconf
  programs.dconf.enable = true;

  security.pam.services.gdm.enableGnomeKeyring = true;

  system.stateVersion = "21.05"; # Did you read the comment?
}

```

Core dump info:
```
$ coredumpctl info 95916 95810
           PID: 95916 (.evolution-cale)
           UID: 1000 (test)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Thu 2021-10-07 10:35:15 CEST (19min ago)
  Command Line: /nix/store/xz2sagk64wcjfja7wx1b4g3hyw4najp1-evolution-with-plugins/libexec/.evolution-calendar-factory-wrapped_
    Executable: /nix/store/iv62wgv9ddn5dmqp3jr11l851x9k5wzq-evolution-data-server-3.40.4/libexec/.evolution-calendar-factory-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/evolution-calendar-factory.service
          Unit: user@1000.service
     User Unit: evolution-calendar-factory.service
         Slice: user-1000.slice
     Owner UID: 1000 (test)
       Boot ID: c806bb1f69c643f483859014d302f1f3
    Machine ID: 3129c2ed7f2145268480635abbde6a6d
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.\x2eevolution-cale.1000.c806bb1f69c643f483859014d302f1f3.95916.1633595715000000.lz4 (inaccessible)
       Message: Process 95916 (.evolution-cale) of user 1000 dumped core.

           PID: 95810 (.gnome-shell-wr)
           UID: 1000 (test)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Thu 2021-10-07 10:36:05 CEST (18min ago)
  Command Line: /nix/store/vl329lbr5vfcr3xjvy3wm66yhcxjqp5g-gnome-shell-40.1/bin/gnome-shell
    Executable: /nix/store/vl329lbr5vfcr3xjvy3wm66yhcxjqp5g-gnome-shell-40.1/bin/.gnome-shell-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/session.slice/org.gnome.Shell@wayland.service
          Unit: user@1000.service
     User Unit: org.gnome.Shell@wayland.service
         Slice: user-1000.slice
     Owner UID: 1000 (test)
       Boot ID: c806bb1f69c643f483859014d302f1f3
    Machine ID: 3129c2ed7f2145268480635abbde6a6d
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.\x2egnome-shell-wr.1000.c806bb1f69c643f483859014d302f1f3.95810.1633595765000000.lz4 (inaccessible)
       Message: Process 95810 (.gnome-shell-wr) of user 1000 dumped core.

```
Additional journal logs immediately following the crash:

```
Oct 07 10:35:16 nixos .gnome-calendar[96230]: Error synchronizing client
Oct 07 10:35:26 nixos systemd[95752]: evolution-addressbook-factory.service: Succeeded.
Oct 07 10:35:38 nixos dbus-daemon[95759]: [session uid=1000 pid=95759] Activating via systemd: service name='org.gnome.evolution.dataserver.Calendar8' unit='evolution-c>
Oct 07 10:35:38 nixos systemd[95752]: Starting Evolution calendar service...
Oct 07 10:35:38 nixos .evolution-wrap[96637]: Your application did not unregister from D-Bus before destruction. Consider using g_application_run().
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:140):client_data_unref: runtime check failed: (client_data->backend_died_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:141):client_data_unref: runtime check failed: (client_data->backend_error_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:142):client_data_unref: runtime check failed: (client_data->notify_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:140):client_data_unref: runtime check failed: (client_data->backend_died_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:141):client_data_unref: runtime check failed: (client_data->backend_error_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:142):client_data_unref: runtime check failed: (client_data->notify_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:140):client_data_unref: runtime check failed: (client_data->backend_died_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:141):client_data_unref: runtime check failed: (client_data->backend_error_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:142):client_data_unref: runtime check failed: (client_data->notify_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:140):client_data_unref: runtime check failed: (client_data->backend_died_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:141):client_data_unref: runtime check failed: (client_data->backend_error_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:142):client_data_unref: runtime check failed: (client_data->notify_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:140):client_data_unref: runtime check failed: (client_data->backend_died_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:141):client_data_unref: runtime check failed: (client_data->backend_error_handler_id == 0)
Oct 07 10:35:38 nixos .evolution-wrap[96637]: (../src/e-util/e-client-cache.c:142):client_data_unref: runtime check failed: (client_data->notify_handler_id == 0)
Oct 07 10:35:38 nixos systemd[95752]: app-gnome-org.gnome.Evolution-96637.scope: Succeeded.
Oct 07 10:35:38 nixos systemd[95752]: app-gnome-org.gnome.Evolution-96637.scope: Consumed 5.528s CPU time.
Oct 07 10:35:38 nixos dbus-daemon[95759]: [session uid=1000 pid=95759] Successfully activated service 'org.gnome.evolution.dataserver.Calendar8'
Oct 07 10:35:38 nixos systemd[95752]: Started Evolution calendar service.
Oct 07 10:35:39 nixos systemd[95752]: Started VTE child process 96876 launched by gnome-terminal-server process 96240.
Oct 07 10:35:48 nixos systemd[95752]: evolution-calendar-factory.service: Succeeded.
```

### Notify maintainers

@dasj19

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[test@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.70, NixOS, 21.05.3509.7daf35532d2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3509.7daf35532d2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ evolution, evolution-ews ]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140853
