From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sentry-sdk: disable tests
Date: Thu, 21 Apr 2022 23:48:16 +0000
Message-ID: <169414.rc855669324@nixpkgs.nixlore.dev>
In-Reply-To: <169414.patch.9277e0002ae9@nixpkgs.nixlore.dev>
References: <169414@nixpkgs.nixlore.dev> <169414.patch.9277e0002ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169414#discussion_r855669324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
> @@ -128,7 +130,17 @@ buildPythonPackage rec {
> [...]
> +    "tests/integrations/django/test_basic.py"
> +    "tests/integrations/pyramid/test_pyramid.py"
> +  ]
> +  # test crashes on aarch64
> +  ++ (if stdenv.buildPlatform != "x86_64-linux" then [
> +    "tests/test_transport.py"
> +    "tests/integrations/threading/test_threading.py"
> +  ] else [ ]);

```suggestion
  ++ lib.optionals (stdenv.buildPlatform != "x86_64-linux") [
    "tests/test_transport.py"
    "tests/integrations/threading/test_threading.py"
  ];
```
