From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mindustry depends on non existing libs
Date: Fri, 08 Apr 2022 19:31:32 +0000
Message-ID: <167915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167915
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Mindustry tries to load `libasound_module_pcm_pulse.so` but it's no there.

### Steps To Reproduce
Steps to reproduce the behavior:
Install and run mindustry in a terminal.
An error like

```console
ALSA lib dlmisc.c:337:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/hjh8ldi38i64b35zkf5bmpqj2zxs0ybw-alsa-lib-1.2.6.1/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
```
I checked the `...w-alsa-lib-1.2.6.1/lib/` and it exists but it has not an `alsa-lib/` subfolder
### Expected behavior
Audio works, no errors in the terminal.

### Notify maintainers
@fgaz  @petabyteboy
 
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.31-2-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(leiserfg): `"home-manager, nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/home/leiserfg/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167915
