From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 02 Aug 2023 13:52:31 +0000
Message-ID: <245509.rc1281940615@nixpkgs.nixlore.dev>
In-Reply-To: <245509.patch.418e03f83cc9@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.patch.418e03f83cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1281940615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/installer/default.nix b/pkgs/development/python-modules/installer/default.nix
> @@ -13,24 +14,43 @@ buildPythonPackage rec {
> [...]
> +    homepage = "https://github.com/pypa/installer";
> +    changelog = "https://github.com/pypa/installer/blob/${src.rev}/docs/changelog.md";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ cpcloud fridh ];
> +    maintainers = teams.python.members ++ [
> +      maintainers.cpcloud
> +      maintainers.tjni
> +    ];

```suggestion
    maintainers = teams.python.members ++ (with maintainers; [ cpcloud tjni ];
```
