From: "mabequinho" <mabequinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipewire, unable to set up filter chain via configuration.nix
Date: Tue, 27 Sep 2022 13:00:54 +0000
Message-ID: <193176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193176
X-GitHub-Login: mabequinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unable to set filter chain via configuration.nix although it works if i put on ~/.config/pipewire/

### Steps To Reproduce
Steps to reproduce the behavior:
1. add a libpipewire-module-filter-chain block inside context.modules via option services.pipewire.config.pipewire.

[pipewireconfnix.txt](https://github.com/NixOS/nixpkgs/files/9655897/pipewireconfnix.txt)

### Expected behavior
Add a extra sound imput(Noise Canceling source).

### Additional context
could be related to[ upgrade from pipewire 0.3.54 to 0.3.55 breaks rnnoise filter](https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/2553)
```
× pipewire.service - PipeWire Multimedia Service
     Loaded: loaded (/etc/systemd/user/pipewire.service; linked-runtime; preset: enabled)
    Drop-In: /nix/store/khly40xfd1j3kdq3hj1s728sbxnx4xn1-user-units/pipewire.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Tue 2022-09-27 09:58:18 -03; 15s ago
   Duration: 18ms
TriggeredBy: × pipewire.socket
    Process: 21658 ExecStart=/nix/store/85bkqah1kxikn0cqmxs3d0q4n527b9g5-pipewire-0.3.56/bin/pipewire (code=exited, status=161)
   Main PID: 21658 (code=exited, status=161)
        CPU: 18ms

set 27 09:58:18 inferno systemd[1142]: pipewire.service: Scheduled restart job, restart counter is at 5.
set 27 09:58:18 inferno systemd[1142]: Stopped PipeWire Multimedia Service.
set 27 09:58:18 inferno systemd[1142]: pipewire.service: Start request repeated too quickly.
set 27 09:58:18 inferno systemd[1142]: pipewire.service: Failed with result 'exit-code'.
set 27 09:58:18 inferno systemd[1142]: Failed to start PipeWire Multimedia Service.
```
```
[E][02881.509507] pw.core      | [          core.c:  382 core_new()] 0x557bbb8330e0: can't find protocol 'PipeWire:Protocol:Native': Operation not supported
[E][02881.509582] mod.filter-chain | [module-filter-ch: 2235 pipewire__module_init()] can't connect: Operation not supported
[E][02881.509791] pw.conf      | [          conf.c:  560 load_module()] 0x557bbb7cd710: could not load mandatory module "libpipewire-module-filter-chain": Operation not supported
[E][02881.509864] default      | [      pipewire.c:  125 main()] failed to create context: Operation not supported

```
### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.9, NixOS, 22.11 (Raccoon), 22.11pre411253.79d3ca08920`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(lucio): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193176
