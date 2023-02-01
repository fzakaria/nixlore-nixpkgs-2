From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openmvs: move binaries to correct location
Date: Wed, 01 Feb 2023 11:11:02 +0000
Message-ID: <212242.rc1093079718@nixpkgs.nixlore.dev>
In-Reply-To: <212242.rc1092390567@nixpkgs.nixlore.dev>
References: <212242@nixpkgs.nixlore.dev> <212242.rc1092390567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212242#discussion_r1093079718
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvs/default.nix b/pkgs/applications/science/misc/openmvs/default.nix
> @@ -18,12 +38,34 @@ stdenv.mkDerivation rec {
>    };
>  
>    # SSE is enabled by default
> -  cmakeFlags = lib.optional (!stdenv.isx86_64) "-DOpenMVS_USE_SSE=OFF";
> +  cmakeFlags = [
> +    "-DOpenMVS_ENABLE_TESTS=OFF"

Great suggestions, I added a check and installCheck phase!
