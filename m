From: "Eken-beep" <Eken-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: manual-combined.drv
Date: Sun, 12 Feb 2023 05:52:18 +0000
Message-ID: <215924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215924
X-GitHub-Login: Eken-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *manual-combined*

### Build log
```
error: builder for '/nix/store/fmgpd7jcrycmxw1qbf2i2g4mbqgrz2mx-manual-combined.drv' failed with exit code 3;
       last 10 log lines:
       > /nix/store/98dz83rz2iz3k7ffqs9rlhmlxbga1bwp-manual-combined/manual-combined.xml:1402: element listitem: Relax-NG validity error : Did not expect element listitem there
       >   1398        not bound to an attribute.</simpara>
       >   1399    <simpara>Some arguments are already passed by default, of which the
       >   1400     following <emphasis>cannot</emphasis> be changed with this option:</simpara>
       >   1401    <itemizedlist>
       >   1402  <listitem><para><simpara><varname>lib</varname>: The nixpkgs library.</simpara>
       >   1403 </para></listitem>
       >   1404      <listitem><para><simpara><varname>config</varname>: The results of all options after merging the values from all modules together.</simpara>
       >
       > /nix/store/98dz83rz2iz3k7ffqs9rlhmlxbga1bwp-manual-combined/manual-combined.xml fails to validate
       For full logs, run 'nix log /nix/store/fmgpd7jcrycmxw1qbf2i2g4mbqgrz2mx-manual-combined.drv'.
error: 1 dependencies of derivation '/nix/store/gyyxw20qp6j3371dzrp431pwwa02gq5f-man-pages.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qbr76xld04kc57s8s72s1dn2jqkmzvdm-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bzgk63asds3vi4f16v8xnj8r3l0y3hq6-man-pages-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9p89688bh58kwcbynijpn1h7ivnsiasq-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n4mppz9x7a0b5vpsf3zppb262p296g5v-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sm2smwql389bmqi78s9hsjzbqgrlna6v-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1vcq3g5xb6vs8b2snp6g8hd2g6x9mg8g-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m8vqav97hs76ajd1rix2n76z23gm6a8r-nixos-system-Compootah-23.05.20221130.e76c78d.drv' failed to build
```
### Additional context

I have no idea what package is causing this but here are all i have installed, it is through home manager it fails as without the home module it builds https://github.com/Eken-beep/Nix-Dotfiles/blob/25d1c4af391ff3e3f343a0d948f94ecbeded6b80/nix-user/home.nix

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/pf0xc9gryi9dyp4c6zmynnp3blc547z9-nix-info
copying path '/nix/store/pf0xc9gryi9dyp4c6zmynnp3blc547z9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10, NixOS, 23.05 (Stoat), 23.05.20221130.e76c78d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(edvin): `"nixpkgs"`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/home/edvin/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215924
