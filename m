From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: install desktop file and icon; enable parallel building
Date: Sat, 05 Jun 2021 23:25:18 +0000
Message-ID: <112719.rc646047976@nixpkgs.nixlore.dev>
In-Reply-To: <112719.rc607412366@nixpkgs.nixlore.dev>
References: <112719@nixpkgs.nixlore.dev> <112719.rc607412366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112719#discussion_r646047976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bzflag/default.nix b/pkgs/games/bzflag/default.nix
> @@ -11,10 +11,20 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-nmRlMwK2V72LX5b+EVCp/4Ch1Tptfoo1E4xrGwIAak0=";
>    };
>  
> +  patches = [ ./bzflag-2.4.20-desktop-file.patch ];

For such simple replaces we are always using substituteInPlace because if we would use patches the repo size would explode. Also if any of the other lines change we don't need to update the patch. It is very unlikely that the path changes at all and if it does someone will notice it.
