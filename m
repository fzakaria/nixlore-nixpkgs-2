From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 02 Aug 2023 13:54:32 +0000
Message-ID: <245509.rc1281943471@nixpkgs.nixlore.dev>
In-Reply-To: <245509.patch.5a828fe7a1b7@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.patch.5a828fe7a1b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1281943471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/build/default.nix b/pkgs/development/python-modules/build/default.nix
> @@ -86,6 +103,9 @@ buildPythonPackage rec {
>      homepage = "https://github.com/pypa/build";
>      changelog = "https://github.com/pypa/build/blob/${version}/CHANGELOG.rst";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ fab ];
> +    maintainers = teams.python.members ++ [
> +      maintainers.fab
> +      maintainers.tjni
> +    ];

```suggestion
    maintainers = teams.python.members ++ (with maintainers; [ fab tjni ];
```
