From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad-testing: init at 7.0-2024-01-07
Date: Sat, 25 Nov 2023 15:33:46 +0000
Message-ID: <255271.rc1405142125@nixpkgs.nixlore.dev>
In-Reply-To: <255271.patch.3aaab6bc2a3d@nixpkgs.nixlore.dev>
References: <255271@nixpkgs.nixlore.dev> <255271.patch.3aaab6bc2a3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255271#discussion_r1405142125
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -75,7 +78,9 @@
>  # }
>  
>  let
> -  baseName = if (stable) then "kicad" else "kicad-unstable";
> +  baseName = if (testing) then "kicad-testing"
> +    else if (stable) then "kicad"
> +    else "kicad-unstable";

Could you add a check to ensure testing and stable are mutually exclusive?
