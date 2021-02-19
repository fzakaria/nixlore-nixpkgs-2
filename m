From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: fix cross-compilation
Date: Fri, 19 Feb 2021 01:23:25 +0000
Message-ID: <113263.rc578860583@nixpkgs.nixlore.dev>
In-Reply-To: <113263.rc577907532@nixpkgs.nixlore.dev>
References: <113263@nixpkgs.nixlore.dev> <113263.rc577907532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263#discussion_r578860583
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -60,15 +64,27 @@ stdenv.mkDerivation rec {
> [...]
> +    wafHook
>      pkg-config
>      bison
>      flex
>      perl
>      perl.pkgs.ParseYapp
>      libxslt
> +    glibc # rpcgen

I don't actually know why I added glibc there. We already have rpcsvc-proto, which provides `rpcgen` (on darwin as well?).

I tried removing `netbsd.rpcgen` from the darwin build. Could someone see if it works?
