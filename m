From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libselinux: fix build with musl
Date: Thu, 15 Apr 2021 16:16:26 +0000
Message-ID: <119472.rc614209462@nixpkgs.nixlore.dev>
In-Reply-To: <119472.patch.8e065f0e2b5f@nixpkgs.nixlore.dev>
References: <119472@nixpkgs.nixlore.dev> <119472.patch.8e065f0e2b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119472#discussion_r614209462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
> @@ -43,6 +43,11 @@ stdenv.mkDerivation rec {
>      "LIBSEPOLA=${lib.getLib libsepol}/lib/libsepol.a"
>    ];
>  
> +  prePatch = lib.optional stdenv.hostPlatform.isMusl ''

```suggestion
  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
```
