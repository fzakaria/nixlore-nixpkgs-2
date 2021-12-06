From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.cryptsetup: fix build
Date: Mon, 06 Dec 2021 20:40:03 +0000
Message-ID: <148948.rc763373061@nixpkgs.nixlore.dev>
In-Reply-To: <148948.patch.a0fcf3aab097@nixpkgs.nixlore.dev>
References: <148948@nixpkgs.nixlore.dev> <148948.patch.a0fcf3aab097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148948#discussion_r763373061
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -24,12 +24,14 @@ stdenv.mkDerivation rec {
>      substituteInPlace tests/unit-utils-io.c --replace "| O_DIRECT" ""
>    '';
>  
> -  NIX_LDFLAGS = "-lgcc_s";
> +  NIX_LDFLAGS = lib.optionalString (!stdenv.targetPlatform.isStatic) "-lgcc_s";

```suggestion
  NIX_LDFLAGS = lib.optionalString (!stdenv.isClang && !stdenv.targetPlatform.isStatic) "-lgcc_s";
```
