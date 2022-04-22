From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.openssh: fix build
Date: Fri, 22 Apr 2022 15:04:38 +0000
Message-ID: <169795.rc856323794@nixpkgs.nixlore.dev>
In-Reply-To: <169795.patch.3d558abf6b5a@nixpkgs.nixlore.dev>
References: <169795@nixpkgs.nixlore.dev> <169795.patch.3d558abf6b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169795#discussion_r856323794
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -37,6 +37,8 @@ stdenv.mkDerivation rec {
>    patches = [
>      ./locale_archive.patch
>  
> +    ./fix-undeclared-maxhostnamelen.patch

Can we fetch this from alpine (https://git.alpinelinux.org/aports/plain/main/openssh/gss-serv.c.patch?id=a7509603971ce2f3282486a43bb773b1b522af83) instead of making our own copy?

(Since it's a static file in Alpine's repo, we can use `fetchurl` instead of `fetchpatch`, so it doesn't matter if openssh is in the bootstrap chain of `fetchpatch` — I think it might be.)
