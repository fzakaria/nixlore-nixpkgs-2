From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mashumaro: init at 3.8.1
Date: Wed, 28 Jun 2023 13:37:56 +0000
Message-ID: <240234.rc1245226094@nixpkgs.nixlore.dev>
In-Reply-To: <240234.patch.ce1d041f0c5b@nixpkgs.nixlore.dev>
References: <240234@nixpkgs.nixlore.dev> <240234.patch.ce1d041f0c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240234#discussion_r1245226094
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mashumaro/default.nix b/pkgs/development/python-modules/mashumaro/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    pendulum
> +    pytest-mock
> +    pytestCheckHook
> +    pyyaml
> +    tomli-w
> +  ] ++ lib.optionals (pythonOlder "3.11") [
> +    tomli
> +  ];

```suggestion
  nativeCheckInputs = [
    ciso8601
    pendulum
    pytest-mock
    pytestCheckHook
  ] ++ lib.flatten (lib.attrValues passthru.optional-dependencies);
```

Pass optional dependencies back in for tests.
