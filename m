From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libertine: rename name to pname&version
Date: Tue, 04 Oct 2022 13:41:59 +0000
Message-ID: <193940.rc986883206@nixpkgs.nixlore.dev>
In-Reply-To: <193940.rc985197167@nixpkgs.nixlore.dev>
References: <193940@nixpkgs.nixlore.dev> <193940.rc985197167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193940#discussion_r986883206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/libertine/default.nix b/pkgs/data/fonts/libertine/default.nix
> @@ -38,6 +41,9 @@ stdenv.mkDerivation {
>      install -m444 -Dt $out/share/texmf/fonts/map       *.map
>    '';
>  
> +  outputHashMode = "recursive";
> +  outputHash = "sha256-/uFOwccWksnShoOhCnhvNFQFswmupUyFiUNkgF/JuUw=";

Please remove this again. There is no need to do this and it disabled the build sandbox and makes updating more complicated. Also it is just a drip on a whetstone when doing a mass rebuild.
