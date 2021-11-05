From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Fri, 05 Nov 2021 16:37:21 +0000
Message-ID: <144037.rc743815998@nixpkgs.nixlore.dev>
In-Reply-To: <144037.rc739887084@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.rc739887084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r743815998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  inherit pname version src;
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ eigen sfml libglvnd ];
> +
> +  phases = [ "buildPhase" "installPhase" ];
> +

leaf packages is basically everything which causes less than a few rebuilds. If you change a core packages you get 1000+ or 5000+ rebuilds.

phases can be overwriten or extended by hooks. build systems or build functions so basically everything which touches a build system or is fundamental to a language.
