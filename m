From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rouge-score: init at 0.1.2
Date: Wed, 03 May 2023 04:16:05 +0000
Message-ID: <229208.rc1183224081@nixpkgs.nixlore.dev>
In-Reply-To: <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
References: <229208@nixpkgs.nixlore.dev> <229208.patch.ed70c1547b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229208#discussion_r1183224081
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rouge-score/default.nix b/pkgs/development/python-modules/rouge-score/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "tar.gz";
> +    hash = "sha256-x9TaJoPmjJq/ATXvkV1jpGZDZm+EjlWKG59+rRf/DwQ=";
> +  };
> +
> +  # the tar file from pypi doesn't come with the test data
> +  patchPhase = ''

It is better to patch with `postPatch` than to override the `patchPhase` behavior, I think.
