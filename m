From: "LucaFulchir" <LucaFulchir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: podman rootless startup: missing dependency in systemd PATH
Date: Sat, 18 Sep 2021 14:01:15 +0000
Message-ID: <138423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138423
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm on nixos unstable

I'm trying to start a rootless podman container via podman. basically define a podman container the nix way, but starting it from a user.  

Podman can not start because it needs the `newuidmap` binary (from the `shadow` package, which is not in the `PATH` of the systemd:

```
Error: command required for rootless mode with multiple IDs: exec: "newuidmap": executable file not found in $PATH
```
Note: all works if we start the same container with the root user

### Steps To Reproduce
Steps to reproduce the behavior:
1. have a non-root user
2. in nix, define a set of subuid/subgid for that user:
```
    users.users = {
      my-podman-user = {
        subUidRanges = [{
          startUid = 200000;
          count = 100000;
        }];
        subGidRanges = [{
          startGid = 200000;
          count = 100000;
        }];
      };
```
3. define a podman container (the only important thing is probably the uidmap/gidmap):
```
  virtualisation = {
    podman.enable = true;
    oci-containers = {
      backend = "podman";
      containers = {
        "alpine" = {
          image = "docker.io/library/alpine:latest";
          extraOptions = [
            "--name=alpine"
            "--systemd=always"
            "-h=test.fqdn"
            "--dns=1.1.1.1"
            "--network=host"
            "--uidmap=0:1:65536"
            "--gidmap=0:1:65536"
          ];
          cmd = [ "sleep" "600" ];
        };
      };
    };
  };
```
4. override the systemd unit of that container so it starts as a non-root user, then add a couple of environment varialbes
```
  systemd = {
    services = {
     "podman-alpine" = {
       serviceConfig = {
         User="my-podman-user";
         Group="my-podman-user";
       };
       environment = {
         HOME="/home/my-podman-user";
         XDG_RUNTIME_DIR="/run/user/${MY_PODMAN_USER_UID}";
         DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/${MY_PODMAN_USER_UID}/bus";
       };
     };
```
5. LOGIN as that user. Important: we need a valid systemd session, with a valid dbus socket. This manual login can be avoided with more nix conf (see later) but it's simpler this way
6. `nix-rebuild switch`
7. `journactl -eu podman-alpine`
```
Error: command required for rootless mode with multiple IDs: exec: "newuidmap": executable file not found in $PATH
```

### Expected behavior
The podman container starts under the given user.

### Additional context

This part is only for those that want to try with a more stable setup, and can be ignored as long as you login as your podman user before starting the podman container

Adapted from here: https://serverfault.com/questions/892465/starting-systemd-services-sharing-a-session-d-bus-on-headless-system

Basically we need to create a valid systemd user session for your podman user, and a dbus one, too

I did not create the systemd-user files like the guide above, but relied on system-level ones since the nix configuration only generates units on system level, not at user level AFAIK

* add systemd lingering for the podman user:
```
  system.activationScripts = {
    enableLingering = ''
      # remove all existing lingering users
      rm -r /var/lib/systemd/linger
      mkdir /var/lib/systemd/linger
      # enable for the subset of declared users
      touch /var/lib/systemd/linger/my-podman-user
    '';
  };
```
* make sure the user dbus session starts at boot (change uid accordingly):
```
  systemd = {
    services = {
     "dbus-podman" = {
        description = "D-Bus for podman user";
        serviceConfig = {
          User="my-podman-user";
          Group="my-podman-user";
        };
        requires = [ "dbus-podman.socket" ];
        serviceConfig = {
          "ExecStart" = "/run/current-system/sw/bin/dbus-daemon --session --address=systemd: --nofork --nopidfile --systemd-activation";
          "ExecReload" = "/run/current-system/sw/bin/dbus-send --print-reply --session --type=method_call --dest=org.freedesktop.DBus / org.freedesktop.DBus.ReloadConfig";
        };
       environment = {
         HOME="/home/pm-ctr";
         XDG_RUNTIME_DIR="/run/user/${MY_PODMAN_UID}";
         DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/${MY_PODMAN_UID}/bus";
       };
     };
    sockets = {
      "dbus-podman" = {
        description = "D-Bus Socket for podman";
        after = [ "network.target" ];
        socketConfig = {
          "ListenStream" = "/run/user/${MY_PODMAN_UID}/bus";
          "SocketUser" = "my-podman-user";
          "SocketGroup" = "my-podman-user";
          "SocketMode" = "0660";
        };
        wantedBy = [ "sockets.target" ];
      };
    };
  };
```
* add the dbus dependency in your previous container systemd override:
```
requires = [ "dbus-podman.service" ];
```

### Notify maintainers

@adisbladis
@saschagrunert
@vdemeester
@zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre316472.47eaf6727bd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138423
