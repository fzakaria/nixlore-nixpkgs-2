From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Mon, 12 Jul 2021 03:58:55 +0000
Message-ID: <116274.c877950146@nixpkgs.nixlore.dev>
In-Reply-To: <116274@nixpkgs.nixlore.dev>
References: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274#issuecomment-877950146
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should add a `runtimeShell` for `pkgsUutils`.

```ShellSession
$ nix build .#pkgsUutils.mpv
error: attribute 'runtimeShell' missing

       at /nix/store/7pl3xlh3q9j2kgxzhmmgb27ndvj1xfj6-source/pkgs/top-level/all-packages.nix:643:79:

          642|
          643|   makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
             |                                                                               ^
          644|                               ../build-support/setup-hooks/make-wrapper.sh;
(use '--show-trace' to show detailed location information)
```
