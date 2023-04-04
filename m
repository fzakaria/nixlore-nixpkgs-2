From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix darwin build
Date: Tue, 04 Apr 2023 12:08:21 +0000
Message-ID: <224411.rc1157149269@nixpkgs.nixlore.dev>
In-Reply-To: <224411.patch.865e0ff515eb@nixpkgs.nixlore.dev>
References: <224411@nixpkgs.nixlore.dev> <224411.patch.865e0ff515eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224411#discussion_r1157149269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
> @@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-P8PTEbTWI+vwWiPvjr4yTwO/JfPzfpUPO0ATi1ILhfk=";
>    };
>  
> -  cargoHash = "sha256-T3Y6WiU6UdLmZiXYekL5cIonqFisU94PpiVlB1sNr9U=";
> +  cargoHash = if stdenv.isLinux then "sha256-T3Y6WiU6UdLmZiXYekL5cIonqFisU94PpiVlB1sNr9U=" else "sha256-a81gKajbifhDqlKlpnA4FzVX+NktqOCRqlajuuYopCg=";

Did someone try to find the root cause of this?
