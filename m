From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] skytemple: 1.3.10 -> 1.4.7
Date: Tue, 08 Nov 2022 08:22:10 +0000
Message-ID: <200020.rc1016275367@nixpkgs.nixlore.dev>
In-Reply-To: <200020.patch.286a5af4598b@nixpkgs.nixlore.dev>
References: <200020@nixpkgs.nixlore.dev> <200020.patch.286a5af4598b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200020#discussion_r1016275367
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skytemple-files/default.nix b/pkgs/development/python-modules/skytemple-files/default.nix
> @@ -21,7 +24,12 @@ buildPythonPackage rec {
> [...]
>  
> -  propagatedBuildInputs = [ appdirs dungeon-eos explorerscript ndspy pillow setuptools skytemple-rust tilequant ];
> +  propagatedBuildInputs = [
> +    appdirs dungeon-eos explorerscript ndspy pillow setuptools skytemple-rust
> +    tilequant pyyaml pmdsky-debug-py
> +    # SpriteCollab’s specific dependancies
> +    aiohttp lru-dict graphql-core gql
> +  ];

`optional-dependencies` help to separate the dependencies. Also, `typing-extensions` is [needed](https://github.com/SkyTemple/skytemple-files/blob/1.4.1/setup.py#L48).

```suggestion
  propagatedBuildInputs = [
    appdirs
    dungeon-eos
    explorerscript
    ndspy
    pillow
    pmdsky-debug-py
    pyyaml
    setuptools
    skytemple-rust
    tilequant
  ] ++ lib.optionals (pythonOlder "3.9") [
    typing-extensions
  ];

  passthru.optional-dependencies = {
    spritecollab = [
      aiohttp
      gql
      graphql-core
      lru-dict
    ] ++ gql.optional-dependencies.aiohttp;
  };
```

Depends on https://github.com/NixOS/nixpkgs/pull/200163
