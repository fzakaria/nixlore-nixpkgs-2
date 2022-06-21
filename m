From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbc: init at 1.09.0 & 1.06-darwin-wip20160505
Date: Tue, 21 Jun 2022 13:22:47 +0000
Message-ID: <178442.rc902613765@nixpkgs.nixlore.dev>
In-Reply-To: <178442.patch.10e296561615@nixpkgs.nixlore.dev>
References: <178442@nixpkgs.nixlore.dev> <178442.patch.10e296561615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178442#discussion_r902613765
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fbc/mac-bin.nix b/pkgs/development/compilers/fbc/mac-bin.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "fbc-mac-bin";
> +  version = "1.06-darwin-wip20160505";
> +
> +  src = fetchzip {
> +    url = "http://tmc.castleparadox.com/temp/fbc-${version}.tar.bz2";

Upstream Darwin support is still abit rough. Some stuff got merged so it can be built & used now but it didn't get bootstrapped by their scripts, so we need to rely on a foreign `fbc`.

This build is from the team that's been working on Darwin support upstream. This should be an okay source IMO.
