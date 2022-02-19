From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix android prebuilt toolchains
Date: Sat, 19 Feb 2022 23:20:10 +0000
Message-ID: <160554.rc810548042@nixpkgs.nixlore.dev>
In-Reply-To: <160554.rc810152728@nixpkgs.nixlore.dev>
References: <160554@nixpkgs.nixlore.dev> <160554.rc810152728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160554#discussion_r810548042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -21,62 +24,121 @@ let
> [...]
> -  binaries = runCommand "ndk-toolchain-binutils" {
> -    pname = "ndk-toolchain-binutils";
> +  binaries = stdenv.mkDerivation {
> +    pname = "${targetConfig}-ndk-toolchain";
>      inherit (androidndk) version;
>      isClang = true; # clang based cc, but bintools ld
> -    nativeBuildInputs = [ makeWrapper ];
> +    nativeBuildInputs = [ makeWrapper python autoPatchelfHook ];

If it is unused sure. Less python 2 is always better.
