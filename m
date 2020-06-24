From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Wed, 24 Jun 2020 08:01:24 +0000
Message-ID: <91218.c648663246@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-648663246
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jsravn with https://github.com/NixOS/nixpkgs/pull/88598 merged, I here are my findings:

I used this VM test description:
```nix
import ./make-test-python.nix ({ pkgs, ... }: {
  name = "chrome-wayland-screensharing";
  meta = with pkgs.stdenv.lib.maintainers; {
    maintainers = [ flokli ];
  };

  machine =
    { pkgs, ... }: {

      imports = [ ./common/user-account.nix ];
      nixpkgs.config.allowUnfree = true;

      virtualisation.memorySize = 1024;

      programs.sway.enable = true;

      services.xserver.enable = true; #??
      services.xserver.displayManager.sddm = {
        enable = true;
        autoLogin = {
          enable = true;
          user = "alice";
        };
      };
      services.xserver.displayManager.defaultSession = "sway";

      hardware.pulseaudio.enable = true;
      sound.enable = true;

      xdg.portal = {
        enable = true;
        extraPortals = with pkgs; [ xdg-desktop-portal-wlr ];
        gtkUsePortal = true;
      };

      services.pipewire.enable = true;
      environment.systemPackages = [
        pkgs.google-chrome-beta
        pkgs.chromium
      ];
    };

    testScript = { nodes, ... }: let
      user = nodes.machine.config.users.users.alice;
    in ''
      machine.start()

      with subtest("Wait for sway to boot up"):
          machine.wait_for_file("/run/user/${toString user.uid}/wayland-0.lock")
          machine.sleep(10)
          # alt+return, run `systemctl --user import-environment`
          # Run chrome
          # Go to chrome://flags and enable the pipewire RTC support (only available in unstable currently).
          # Go to https://mozilla.github.io/webrtc-landing/gum_test.html and try to screenshare.
          # for a real NixOS tests, this needs to be tested without having to rely on networking
    '';
})
```

I manually built the test driver using`nix-build nixos/tests/chrome-wayland.nix -A driver`, ran the VM via `result/bin/nixos-run-vms` and then followed the comments in the script. This obviously still needs some work for a proper test.


My findings:

 - The user needs to `systemctl --user import-environment`, as shown in the example in https://nixos.wiki/wiki/Sway.

Error messages otherwise:
```
machine # [  148.124107] pipewire[3540]: [E][000000148.056183][dbus.c:319 impl_get_connection()] Failed to connect to system bus: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
machine # [  148.126469] pipewire[3540]: [E][000000148.058780][module-portal.c:782 pipewire__module_init()] Failed to connect to system bus
machine # [  148.128040] pipewire[3540]: [E][000000148.058790][impl-module.c:281 pw_context_load_module()] "/nix/store/q29k6dmcr54sr3s6qbvai42hcrrawpvh-pipewire-0.3.6-lib/lib/pipewire-0.3/libpipewire-module-portal.so": failed to initialize: Cannot allocate memory
machine # [  148.133684] pipewire[3540]: [E][000000148.058853][daemon-config.c:202 pw_daemon_config_run_commands()] could not run command load-module: could not load module "libpipewire-module-portal": Cannot allocate memory
machine # [  148.138694] pipewire[3540]: [E][000000148.058860][main.c:123 main()] failed to run config commands: Cannot allocate memory
```

This is especially annoying, as `pipewire` is socket-activated, and needs to be restarted if it has already been before the `import-environment` was run. We should really do this in a `sway` NixOS module in a sane way.

Using `google-chrome-beta` as a client, the daemon doesn't segfault anymore, but it still complains about the protocol:
```
machine # [  209.423267] pipewire[3798]: [W][000000209.355581][module-rtkit.c:499 idle_func()] could not make thread realtime: No such file or directory
machine # [  209.446129] pipewire[3800]: [E][000000209.378505][bluez5-dbus.c:2022 get_managed_objects_reply()] GetManagedObjects() failed: org.freedesktop.DBus.Error.ServiceUnknown
machine # [  226.724437] pipewire[3798]: [W][000000226.656777][impl-client.c:608 pw_impl_client_update_permissions()] client 0x2161890: invalid global 469835776
machine # [  226.735033] pipewire[3798]: [W][000000226.667615][impl-client.c:608 pw_impl_client_update_permissions()] client 0x2175410: invalid global 469834768
machine # [  260.104445] pipewire[3798]: [W][000000260.036721][impl-client.c:608 pw_impl_client_update_permissions()] client 0x2189190: invalid global 469842528
```

Using `chromium`, the daemon doesn't complain about the protocol. I can share the screen, but it's mostly black (I mostly seem to be sharing a mouse cursor moving around a black screen)


We might also need to explicitly enable audio when the pipewire daemon - I saw some complaints in the log, and enabled both pulseaudio and `hardware.sound`, but I assume `hardware.sound` only should be sufficient.
