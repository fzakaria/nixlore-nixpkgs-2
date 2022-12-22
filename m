From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: add gpsd and limesuite
Date: Thu, 22 Dec 2022 00:36:05 +0000
Message-ID: <207159.rc1054976151@nixpkgs.nixlore.dev>
In-Reply-To: <207159.patch.e070f9f07714@nixpkgs.nixlore.dev>
References: <207159@nixpkgs.nixlore.dev> <207159.patch.e070f9f07714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207159#discussion_r1054976151
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/limesuite/default.nix b/pkgs/applications/radio/limesuite/default.nix
> @@ -19,20 +20,21 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DOpenGL_GL_PREFERENCE=GLVND"
> -  ];
> +  ] ++ lib.optional withGui "-DENABLE_GUI=OFF";

```suggestion
  ] ++ lib.optional (!withGui) "-DENABLE_GUI=OFF";
```
