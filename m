From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mm: init at 0.8.1
Date: Mon, 06 Jun 2022 08:07:32 +0000
Message-ID: <176486.rc889917839@nixpkgs.nixlore.dev>
In-Reply-To: <176486.rc889895539@nixpkgs.nixlore.dev>
References: <176486@nixpkgs.nixlore.dev> <176486.rc889895539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176486#discussion_r889917839
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mm/default.nix b/pkgs/development/ocaml-modules/mm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "savonet";
> +    repo = "ocaml-mm";
> +    rev = "v${version}";
> +    sha256 = "sha256-7ozt+OgKNxMnjl2R+/ce27ZyL+T6BShvnnFE5BasJC4=";
> +  };
> +
> +  buildInputs = [ dune-configurator ];
> +  propagatedBuildInputs = [ alsa ao mad pulseaudio theora ]; # ocamlsdl is blocked in nixpkgs from building for ocaml >= 4.06

ocamlsdl is an optional dependency for mm, but the minimalOcamlversion in mm is above the maximum version allowed for  ocamlsdl in nixpkgs. See https://github.com/NixOS/nixpkgs/blob/a43da8cc8b1f2ed2849f14b8f8f18f813883b7e3/pkgs/development/ocaml-modules/ocamlsdl/default.nix#L7-L9
