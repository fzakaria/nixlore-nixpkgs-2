From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 1.14.0 -> 2.1.2
Date: Mon, 29 Aug 2022 23:33:29 +0000
Message-ID: <182981.rc957874768@nixpkgs.nixlore.dev>
In-Reply-To: <182981.patch.d4645efac056@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev> <182981.patch.d4645efac056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981#discussion_r957874768
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -24,41 +24,35 @@ in
> [...]
>      resolvelib
> +    rich
>      shellingham
>      tomli
>      tomlkit
> +    unearth
> +    virtualenv
>    ] ++ lib.optionals (pythonOlder "3.8") [

```suggestion
  ]
  ++ cachecontrol.optional-dependencies.filecache
  ++ lib.optionals (pythonOlder "3.8") [
```

https://github.com/pdm-project/pdm/blob/main/pyproject.toml#L26
