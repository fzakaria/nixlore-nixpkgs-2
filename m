From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Sun, 04 Jun 2023 16:34:17 +0000
Message-ID: <235798.rc1216884339@nixpkgs.nixlore.dev>
In-Reply-To: <235798.rc1216047776@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.rc1216047776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1216884339
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  propagatedBuildInputs = [ cython ];
> +
> +  nativeBuildInputs = [ mecab setuptools-scm ];
> +

I’m Japanese, so I’m familiar with these kinds of errors.
We need to add `unidic` to `nativeCheckInputs` too.

> Note this will take up 770MB on disk after install. If you want a small package, try [unidic-lite](https://github.com/polm/unidic-lite).
https://github.com/polm/unidic-py#unidic-py


(It might be better to use `unidic-lite` here.)
