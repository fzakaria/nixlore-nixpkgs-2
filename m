From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst_all_1.gst-plugins-base fails to build on aarch64-linux via binfmt
Date: Sun, 16 Jan 2022 21:38:40 +0000
Message-ID: <155262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155262
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gst_all_1.gst-plugins-base fails to build when targetting aarch64-linux (emulated via binfmt). Native compilation on x86-64 works fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On an x86-64 NixOS machine with `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`
2. In a nixpkgs checkout with commit b5b0c4e1cb4c75c3f9ab38f8f9b30eea6aa7fb86
2. Execute `nix-build -A gst_all_1.gst-plugins-base --option system aarch64-linux`

```
$ nix log /nix/store/0zb919yfyvgyn297nxvlm68m822xy5sx-gst-plugins-base-1.18.4.drv
[...]
ERROR: can't resolve libraries to shared libraries: gsttag-1.0
```

Full log: https://paste.debian.net/1227319/

### Expected behavior
I expect the nix-build command to succeed in building gst-plugins-base.

### Additional context
This builds successfully with `nix-build -A gst_all_1.gst-plugins-base` (i.e. native compilation).

### Notify maintainers

@matthewbauer

### Metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.07 MiB download, 0.34 MiB unpacked):
  /nix/store/lwcfw5vyjlzrs35k1hanv21j1q2s5c5w-stdenv-linux
  /nix/store/w14py6k30j21z8rnymcj8dsjcm9cxkqi-bash-interactive-5.1-p12-dev
copying path '/nix/store/w14py6k30j21z8rnymcj8dsjcm9cxkqi-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lwcfw5vyjlzrs35k1hanv21j1q2s5c5w-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155262
