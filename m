From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update nrfutil and dependencies.
Date: Fri, 08 Jul 2022 15:27:06 +0000
Message-ID: <180075.rc916925295@nixpkgs.nixlore.dev>
In-Reply-To: <180075.rc916388298@nixpkgs.nixlore.dev>
References: <180075@nixpkgs.nixlore.dev> <180075.rc916388298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180075#discussion_r916925295
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pc-ble-driver/default.nix b/pkgs/development/libraries/pc-ble-driver/default.nix
> @@ -15,6 +15,13 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  # Include upstream patch to allow building with GCC 11.
> +  patches = (fetchpatch {
> +    url = "https://github.com/NordicSemiconductor/pc-ble-driver/commit/37258e65bdbcd0b4369ae448faf650dd181816ec.patch";
> +      sha256 = "sha256-gOdzIW8YJQC+PE4FJd644I1+I7CMcBY8wpF6g02eI5g=";
> +    })
> +  ;

Thank you. I applied this change and rebased on latest master.
