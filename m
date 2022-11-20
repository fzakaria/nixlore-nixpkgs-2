From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.executing: 0.8.2 -> 1.2.0
Date: Sun, 20 Nov 2022 18:43:29 +0000
Message-ID: <202076.rc1027334872@nixpkgs.nixlore.dev>
In-Reply-To: <202076.patch.a19c5eab67f9@nixpkgs.nixlore.dev>
References: <202076@nixpkgs.nixlore.dev> <202076.patch.a19c5eab67f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202076#discussion_r1027334872
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executing/default.nix b/pkgs/development/python-modules/executing/default.nix
> @@ -25,10 +27,10 @@ buildPythonPackage rec {
> [...]
>  
> -  # Tests appear to run fine (Ran 22 tests in 4.076s) with setuptoolsCheckPhase
> -  # but crash with pytestCheckHook
>    checkInputs = [
> +    pytestCheckHook
>      asttokens
> +    littleutils
>    ];

Per [this line in setup.cfg](https://github.com/alexmojaki/executing/blob/master/setup.cfg#L37), let's add:

```
] ++ lib.optionals (pythonAtLeast "3.11") [
  rich
];
```
