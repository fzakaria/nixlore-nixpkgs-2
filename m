From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: fix cross-compilation
Date: Wed, 17 Feb 2021 20:04:13 +0000
Message-ID: <113263.rc577907532@nixpkgs.nixlore.dev>
In-Reply-To: <113263.patch.773369673c77@nixpkgs.nixlore.dev>
References: <113263@nixpkgs.nixlore.dev> <113263.patch.773369673c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263#discussion_r577907532
X-GitHub-Login: symphorien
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

I suspect this does not build on darwin.
