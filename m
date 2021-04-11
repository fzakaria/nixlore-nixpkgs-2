From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-randomly: 3.5.0 -> 3.6.0
Date: Sun, 11 Apr 2021 21:18:35 +0000
Message-ID: <118588.rc611247416@nixpkgs.nixlore.dev>
In-Reply-To: <118588.rc610066935@nixpkgs.nixlore.dev>
References: <118588@nixpkgs.nixlore.dev> <118588.rc610066935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118588#discussion_r611247416
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-entry-points-selectable/default.nix b/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    importlib-metadata
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {

```
nix-shell -p python3 --run "python -c 'import pkgutil'"
```

succeeds, so seems to be a standard library.

Seems like the only thing we may need to propagate is pytest.
