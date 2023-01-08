From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-watcom-v2-unwrapped: unstable-2022-10-03 -> unstable-2023-01-30, more platforms
Date: Sun, 08 Jan 2023 15:27:42 +0000
Message-ID: <203943.rc1064161253@nixpkgs.nixlore.dev>
In-Reply-To: <203943.rc1059695455@nixpkgs.nixlore.dev>
References: <203943@nixpkgs.nixlore.dev> <203943.rc1059695455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203943#discussion_r1064161253
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
> @@ -120,7 +120,7 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = "https://open-watcom.github.io";
>      license = licenses.watcom;
> -    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "x86_64-windows" "i686-windows" ];
> +    platforms = with platforms; arm ++ aarch64 ++ x86 ++ mips; # ++ powerpc

No, just Unix in general really isn't right… If this is too specific for you then I'll compromise by just marking some known-incompatible platforms in `badPlatforms`.
