From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: Add documentationTarball to lib
Date: Sat, 07 Nov 2020 12:54:51 +0000
Message-ID: <103066.rc519174809@nixpkgs.nixlore.dev>
In-Reply-To: <103066.patch.02a5994bc4ad@nixpkgs.nixlore.dev>
References: <103066@nixpkgs.nixlore.dev> <103066.patch.02a5994bc4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103066#discussion_r519174809
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell-documentationTarball/default.nix b/pkgs/test/haskell-documentationTarball/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +let
> +  drv = haskellPackages.vector;
> +  docs = pkgs.haskell.lib.documentationTarball drv;
> +
> +in pkgs.runCommand "test haskell.lib.documentationTarball" { } ''
> +  tar xvzf "${docs}/${drv.name}-docs.tar.gz"
> +  files=$(find . -type f)

It looks like this isn't being used anywhere?

```suggestion
```

Other than this, this PR looks good!
