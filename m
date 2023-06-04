From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Sun, 04 Jun 2023 16:10:06 +0000
Message-ID: <235798.rc1216860143@nixpkgs.nixlore.dev>
In-Reply-To: <235798.rc1216047776@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.rc1216047776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1216860143
X-GitHub-Login: Laurent2916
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

Thanks for the tip !
`fugashi` is now successfully imported, though as you said another package is needed.

I tried to package [`unidic`](https://github.com/polm/unidic-py), but it did not work.

I also tried to package [`ipadic`](https://github.com/polm/ipadic-py), and now some tests are passing !
Most other tests result in a :
```
UnicodeDecodeError: 'utf-8' codec can't decode bytes in position 0-1: unexpected end of data
```
