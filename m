From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 21:19:23 +0000
Message-ID: <126531.rc659225027@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.87619729b918@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.87619729b918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659225027
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/vikunja/frontend.nix b/pkgs/servers/web-apps/vikunja/frontend.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-/KCpsPEhCJz+1pLisSviFP/VCiXUD6N9l1ZragOd2Go=";
> +  };
> +  frontend-modules = mkYarnPackage rec {
> +    name = "vikunja-frontend-modules";
> +    inherit version src;
> +
> +    packageJSON = ./frontend-package.json;

Is it really required to keep the `package.json` and generated `yarn2nix` files in the repo? AFAIU `yarn2nix` will regenerate them based on the content of the repo itself so these are rather redundant.
