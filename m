From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix darwin build
Date: Tue, 04 Apr 2023 14:32:26 +0000
Message-ID: <224411.rc1157349529@nixpkgs.nixlore.dev>
In-Reply-To: <224411.rc1157149269@nixpkgs.nixlore.dev>
References: <224411@nixpkgs.nixlore.dev> <224411.rc1157149269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224411#discussion_r1157349529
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

oh, well but on the next bump this will likely need to extra attention because I personally do not care to much about darwin.
