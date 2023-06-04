From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Sun, 04 Jun 2023 15:00:33 +0000
Message-ID: <235798.rc1216782942@nixpkgs.nixlore.dev>
In-Reply-To: <235798.rc1216047776@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.rc1216047776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1216782942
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

I can import this manually, so it seems that the directory where the test runs is the problem.
Please add
```nix
preCheck = ''
  cd fugashi
'';
```
However, this library needs to package [unidic](https://github.com/polm/unidic-py) in order to actually work.
