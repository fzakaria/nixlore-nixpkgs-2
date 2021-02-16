From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: fix cross-compilation
Date: Tue, 16 Feb 2021 06:52:20 +0000
Message-ID: <113263.rc576584798@nixpkgs.nixlore.dev>
In-Reply-To: <113263.patch.773369673c77@nixpkgs.nixlore.dev>
References: <113263@nixpkgs.nixlore.dev> <113263.patch.773369673c77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263#discussion_r576584798
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -60,15 +64,25 @@ stdenv.mkDerivation rec {
> [...]
>      bison
>      flex
>      perl
>      perl.pkgs.ParseYapp
>      libxslt
> +    glibc # rpcgen
> +    buildPackages.stdenv.cc
> +    heimdal

It might be hard to see why this is in nativBuildInputs otherwise:

```suggestion
    heimdal # asn1_compile/compile_et
```
