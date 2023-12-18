From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Mon, 18 Dec 2023 13:28:17 +0000
Message-ID: <254845.rc1430144500@nixpkgs.nixlore.dev>
In-Reply-To: <254845.patch.84ba69f030f4@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev> <254845.patch.84ba69f030f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#discussion_r1430144500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx/psw/default.nix b/pkgs/os-specific/linux/sgx/psw/default.nix
> @@ -75,8 +76,7 @@ stdenv.mkDerivation rec {
>  
>    dontUseCmakeConfigure = true;
>  
> -  # Randomly fails if enabled
> -  enableParallelBuilding = false;
> +  enableParallelBuilding = true;

That's set by default by cmake, so it is redundant to set it to true here. Please remove
