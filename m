From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.ocamlPackages.ocaml: -r and -pie may not be used together
Date: Wed, 26 May 2021 13:34:23 +0000
Message-ID: <124476.c848774496@nixpkgs.nixlore.dev>
In-Reply-To: <124476@nixpkgs.nixlore.dev>
References: <124476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124476#issuecomment-848774496
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting points to 4e9dc46dea0ef8cf15c567fa863796bb23099d0b by @utsl42. Nathan, do you have a hunch?
```
commit 4e9dc46dea0ef8cf15c567fa863796bb23099d0b
Author: Nathan Hawkins <utsl@utsl.org>
Date:   Sat Oct 24 22:34:50 2020 +0000

    stdenv: Fix hardening default for pkgsMusl to reenable -pie
    
    defaultHardeningFlags is set to enable pie for Musl, but is not
    actually used because the default is never put into
    NIX_HARDENING_ENABLE. That still works for cases other than Musl
    only because NIX_HARDENING_ENABLE is defaulted in the binutils and
    cc-wrapper setup-hook.sh scripts.

 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```
