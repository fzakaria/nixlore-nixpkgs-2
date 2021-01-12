From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.osqp: 0.6.1 -> 0.6.2
Date: Tue, 12 Jan 2021 00:37:30 +0000
Message-ID: <109061.rc555431729@nixpkgs.nixlore.dev>
In-Reply-To: <109061.patch.93fcc6b553ae@nixpkgs.nixlore.dev>
References: <109061@nixpkgs.nixlore.dev> <109061.patch.93fcc6b553ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109061#discussion_r555431729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qdldl/default.nix b/pkgs/development/python-modules/qdldl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    scipy
> +  ];
> +
> +  pythonImportsCheck = [ "qdldl" ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +  dontUseSetuptoolsCheck = true;
> +  # for nixos-20.03

20.03 is EOL and no longer supported. We do not backport anything either so this should be removed.

Also pre, post and phase overwrites should use

```
= ''
'';
```
