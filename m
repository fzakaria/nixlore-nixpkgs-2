From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Mon, 24 May 2021 22:00:06 +0000
Message-ID: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `pkgs.steam` installed, and as of 24-05-2021 it fails with the following output:

```
Running Steam on nixos 20.09.4169.ac60476ed94 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Error: You are missing the following 32-bit libraries, and Steam may not run:
libpipewire-0.3.so.0
Can't find 'steam-runtime-check-requirements', continuing anyway
…
[elided for brevity]
…
Failed to load steamui.so - dlerror(): libpipewire-0.3.so.0: cannot open shared object file: No such file or directory
[2021-05-24 17:47:57] Shutdown
```

**To Reproduce**

1. install `pkgs.steam` on stable channel 21.05
2. execute `steam`

**Notes and findings**

- I do not use pipewire. This bug seems to happen regardless.
- This bug seems fresh. See [a corresponding discussion](https://forum.manjaro.org/t/steam-beta-client-fails-to-start-since-today-32-bit-pipewire-support-missing/67780/2) on the Manjaro forums.
- As far as I can tell, `libpipewire-0.3.so.0` is not available in nixpkgs.
- This may be fixed in the new Steam runtime. 

**Notify maintainers**

@jagajaga. Thank you!

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.119, NixOS, 20.09.4169.ac60476ed94 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixpkgs-20.09.4169.ac60476ed94"`
 - channels(matt): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.steam
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124308
