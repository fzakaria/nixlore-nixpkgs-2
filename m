From: "LeifAndersen" <LeifAndersen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenLDAP regression, ppolicy overlay missing in 22.05
Date: Mon, 06 Jun 2022 17:14:23 +0000
Message-ID: <176578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176578
X-GitHub-Login: LeifAndersen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In NixOS 22.11, the file `"${pkgs.openldap}/etc/schema/ppolicy.ldif"` was part of the openldap package. In nixos 22.05, it seems to have disappeared with no replacement.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install openldap (from nixos 22.05)
2. Go to `"${pkgs.openldap}/etc/schema/`
3. Note that ppolicy.ldif is missing.

### Expected behavior
I expected ppolicy.ldif to be part of the openldap package, as it was in NixOS 22.11.  (Or at least in some other optional openldap 'plugin' package.)

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers
@ajs124 @dasJ @mweinelt 

### Metadata
I did have to downgrade back to 21.11, so right now its:

```
leif@nixos ~ $ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.07 MiB download, 0.34 MiB unpacked):
  /nix/store/pbh7amf03i8fj84x5gh5dw2ir6g20w04-bash-interactive-5.1-p8-dev
  /nix/store/ydi7m5hgm1qd4r67z0vp8vjr14s8jh3p-stdenv-linux
copying path '/nix/store/pbh7amf03i8fj84x5gh5dw2ir6g20w04-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ydi7m5hgm1qd4r67z0vp8vjr14s8jh3p-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.118, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337786.2de556c4cd4, nixos-old-21.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176578
