From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-watcom-v2-unwrapped: unstable-2022-10-03 -> unstable-2023-01-30, more platforms
Date: Tue, 31 Jan 2023 19:53:12 +0000
Message-ID: <203943.rc1092408905@nixpkgs.nixlore.dev>
In-Reply-To: <203943.patch.d32b1cbc6cfd@nixpkgs.nixlore.dev>
References: <203943@nixpkgs.nixlore.dev> <203943.patch.d32b1cbc6cfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203943#discussion_r1092408905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
> @@ -120,7 +123,8 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = "https://open-watcom.github.io";
>      license = licenses.watcom;
> -    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "x86_64-windows" "i686-windows" ];
> +    platforms = with platforms; windows ++ unix;
> +    badPlatforms = platforms.riscv ++ [ "powerpc64-linux" "powerpc64le-linux" "mips64el-linux" ];

We don't have any hydra builders for those platforms and they have a rather low support tier, so I wouldn't be surprised if not many of the dependencies already fail to build.
