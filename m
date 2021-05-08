From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 16:47:44 +0000
Message-ID: <122201.c835426167@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835426167
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Prefixes tested

 - `gh pr checkout #122201`
 - pick a random letter
 - edit your github handle next to it (in this comment)
 - run nix-build
 - report or push any fixes
 - ping maintainers of test scripts that don't build for other reasons (happens with broken packages sometimes)

The command to run is as follows. Replace `XXXXX` by a letter.
```
export MYPREFIX=XXXXX NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests'
```
If you don't have privileges on the nixpkgs repo, leave a comment of your own instead.

 - [x] _ @roberth
 - [x] a @roberth
 - [x] b @roberth #122215
 - [x] c @Ma27
 - [x] d @blaggacao
 - [x] e @roberth (excl ec2-* build failures)
 - [x] f @blaggacao
 - [x] g @roberth (excl graphite-web build failure)
 - [x] h @blaggacao
 - [x] i @blaggacao
 - [x] j @blaggacao
 - [x] k @blaggacao
 - [x] l @blaggacao
 - [x] m @roberth (except mongodb, which is taking a long time to build)
 - [x] n @blaggacao
 - [x] o @roberth
 - [x] p @roberth #122244 #122250
 - [x] q @blaggacao
 - [x] r @roberth
 - [x] s @roberth
 - [x] t @roberth
 - [x] u @blaggacao #122257
 - [x] v @blaggacao
 - [x] w @Ma27 (`nixos/tests/wasabibackend.nix` doesn't evaluate though, cc @mmahut )
 - [x] x @aszlig
 - [x] y @aszlig
 - [x] z @Ma27
 - [x] _nested attributes_ @roberth (excluding unrelated failures)

nested attributes
instructions tbd

- [x] bitwarden
- [x] boot
- [x] certmgr
- [x] containers-custom-pkgs
- [x] elk
- [x] gitea
- [x] hostname
- [x] hydra
- [x] hadoop
- [x] ihatemoney
- [x] initrd-secrets
- [x] installed-tests
- [x] installer
- [x] kafka
- [x] kerberos
- [x] kernel-generic
- [x] keycloak
- [x] keymap
- [x] krb5
- [x] kubernetes.*.*
- [x] latestKernel
- [x] matomo
- [x] nat
- [x] networking.*.*
- [x] nextcloud
- [x] nfs3
- [x] nfs4
- [x] nginx-variants
- [x] oci-containers
- [x] openldap
- [x] php*
- [x] postgresql
- [x] postgresql-wal-receiver
- [x] predictable-interface-names
- [x] prometheus-exporters
- [x] redmine
- [x] rspamd
- [x] rsyslogd
- [x] sddm
- [x] systemd-boot
- [x] vector
- [x] virtualbox
- [x] wireguard
- [x] zfs
