From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyshark: remove stale comment
Date: Sun, 14 Aug 2022 00:01:21 +0000
Message-ID: <186509.rc945210213@nixpkgs.nixlore.dev>
In-Reply-To: <186509.patch.d31b3a3edd6a@nixpkgs.nixlore.dev>
References: <186509@nixpkgs.nixlore.dev> <186509.patch.d31b3a3edd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186509#discussion_r945210213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyshark/default.nix b/pkgs/development/python-modules/pyshark/default.nix
> @@ -36,7 +34,7 @@ buildPythonPackage rec {
>    ];
>  
>    preCheck = ''
> -    export HOME=$TMPDIR
> +    export HOME=$(mktemp -d);

```suggestion
    export HOME=$(mktemp -d)
```
also it does not really matter. Both achieve the same result
