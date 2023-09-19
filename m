From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.type-infer: init at 0.0.15
Date: Tue, 19 Sep 2023 23:06:36 +0000
Message-ID: <256148.rc1330788714@nixpkgs.nixlore.dev>
In-Reply-To: <256148.patch.ef0af5b000ab@nixpkgs.nixlore.dev>
References: <256148@nixpkgs.nixlore.dev> <256148.patch.ef0af5b000ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256148#discussion_r1330788714
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/type-infer/default.nix b/pkgs/development/python-modules/type-infer/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  # PyPI package does not include tests
> +  doCheck = false;
> +
> +  # Package import requires NLTK data to be downloaded
> +  # It is the only way to set NLTK_DATA environment variable,
> +  # so that it is available in pythonImportsCheck
> +  NLTK_DATA = testNltkData;

```suggestion
  env.NLTK_DATA = testNltkData;
```
