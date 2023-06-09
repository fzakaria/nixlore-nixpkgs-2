From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Fri, 09 Jun 2023 02:13:31 +0000
Message-ID: <235798.rc1223757904@nixpkgs.nixlore.dev>
In-Reply-To: <235798.patch.e2d726c15172@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.patch.e2d726c15172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1223757904
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unidic/default.nix b/pkgs/development/python-modules/unidic/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "polm";
> +    repo = "unidic-py";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-srhQDXGgoIMhYuCbyQB3kF4LrODnoOqLbjBQMvhPieY=";
> +  };
> +
> +  postPatch = ''

`python -m unidic download` is failed.
It seems to need to explicitly fetch the dict and patch the `dicdir`.
