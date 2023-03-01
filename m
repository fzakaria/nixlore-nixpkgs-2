From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-02-27
Date: Wed, 01 Mar 2023 10:49:25 +0000
Message-ID: <218614.rc1121512874@nixpkgs.nixlore.dev>
In-Reply-To: <218614@nixpkgs.nixlore.dev>
References: <218614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218614#discussion_r1121512874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydocstyle/default.nix b/pkgs/development/python-modules/pydocstyle/default.nix
> @@ -1,32 +1,44 @@
> [...]
>    propagatedBuildInputs = [
>      snowballstemmer
> +  ] ++ lib.optionals (pythonOlder "3.11") [
> +    tomli
> +  ];
> +
> +  passthru.optional-dependencies.toml = [
> +    tomli

This is duplicated, we could just condense this to always include tomli
