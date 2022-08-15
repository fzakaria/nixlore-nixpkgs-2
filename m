From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 13:06:48 +0000
Message-ID: <186564.rc945709158@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945709158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
> @@ -106,7 +106,7 @@ in stdenv.mkDerivation rec {
>      "--localstatedir=/var"
>    ];
>  
> -  nativeBuildInputs = [ rpcsvc-proto autoconf automake ];
> +  nativeBuildInputs = [ rpcsvc-proto autoconf automake makeWrapper ];

```suggestion
  nativeBuildInputs = [ autoconf automake bison flex libtool makeWrapper pkg-config rpcsvc-proto ];
```
