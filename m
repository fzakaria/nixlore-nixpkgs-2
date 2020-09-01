From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hspell: fix cross-platform build issues
Date: Tue, 01 Sep 2020 21:56:23 +0000
Message-ID: <96896.rc481454517@nixpkgs.nixlore.dev>
In-Reply-To: <96896.patch.67f0a216e5c8@nixpkgs.nixlore.dev>
References: <96896@nixpkgs.nixlore.dev> <96896.patch.67f0a216e5c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96896#discussion_r481454517
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hspell/default.nix b/pkgs/development/libraries/hspell/default.nix
> @@ -1,27 +1,62 @@
> [...]
> +      platforms = platforms.all;
> +      license = licenses.gpl2;
> +      maintainers = [ maintainers.kampka ];
> +    };
>    };
> -}
> +
> +  bootstrap = stdenv.mkDerivation (mkDrv{ pname = "hspell-bootstrap"; } // {

This shouldn't need to be in a separate derivation. I think you can just do something like:

```
preBuild = ''
  make CC=${buildPackages.stdenv.cc}/bin/cc find_sizes
'';
```

to avoid it. Ideally we should patch hspell to do the right thing (use $(CC) for hspell and $(BUILD_CC) for find_sizes).
