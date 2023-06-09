From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Fri, 09 Jun 2023 02:07:54 +0000
Message-ID: <235798.rc1223754292@nixpkgs.nixlore.dev>
In-Reply-To: <235798.patch.89fac5de5079@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.patch.89fac5de5079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1223754292
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    hash = "sha256-VDqRhJiNDbKFE284EAUS0d5T9cl8kgyHjh+r/HjjDY8=";
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = [ cython mecab setuptools-scm ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ipadic unidic-lite ];

```suggestion
  nativeCheckInputs = [
    ipadic
    pytestCheckHook
  ] ++ optional-dependencies.unidic-lite;
  
  passthru.optional-dependencies = {
    unidic-lite = [
      unidic-lite
    ];
    unidic = [
      unidic
    ];
  };
```
We can use `passthru.optional-depencies` here.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#optional-extra-dependencies-python-optional-dependencies
