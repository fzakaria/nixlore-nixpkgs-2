From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Wed, 21 Apr 2021 23:53:43 +0000
Message-ID: <119573.rc617969140@nixpkgs.nixlore.dev>
In-Reply-To: <119573.patch.ff795a714b54@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.patch.ff795a714b54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r617969140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmart-smartx/default.nix b/pkgs/development/python-modules/pysmart-smartx/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  # tests require contextlib.nested
> +  doCheck = !isPy3k;
> +
> +  checkInputs = [ pytest mock ];
> +
> +  checkPhase = ''
> +    py.test $src/pySMART/test

```suggestion
    py.test test
```

Does pytest not find the test directory automatically? Also this could use pytestCheckHook.
