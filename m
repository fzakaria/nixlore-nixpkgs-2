From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imdbpy: init at 2020.9.25
Date: Fri, 23 Oct 2020 01:37:19 +0000
Message-ID: <101436.rc510547594@nixpkgs.nixlore.dev>
In-Reply-To: <101436.rc510544384@nixpkgs.nixlore.dev>
References: <101436@nixpkgs.nixlore.dev> <101436.rc510544384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101436#discussion_r510547594
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imdbpy/default.nix b/pkgs/development/python-modules/imdbpy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "2020.9.25";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1p3j9j1jcgbw4626cvgpryhvczy9gzlg0laz6lflgq17m129gin2";
> +  };
> +
> +  patches = [ ./sql_error.patch ]; # Already fixed in master, but not yet in the current release. This can be removed upon the next version update

That's what i initially tried as well, however when using [the entire commit](https://github.com/alberanid/imdbpy/commit/028da9fbb8737cbacfee122810157d1843bf88e0) the patch doesn't seem to apply properly:
```
applying patch /nix/store/l3mj5qsjl2vh5xn1wgv958pdlmfl3yg4-028da9fbb8737cbacfee122810157d1843bf88e0.patch
patching file CHANGELOG.txt
Hunk #1 FAILED at 1.
1 out of 1 hunk FAILED -- saving rejects to file CHANGELOG.txt.rej
patching file CREDITS.txt
patching file bin/imdbpy2sql.py
patching file imdb/parser/sql/__init__.py
builder for '/nix/store/pz2w0j0cb9qg6sk30qdnimfmbwfbjhf3-python3.8-IMDbPY-2020.9.25.drv' failed with exit code 1
error: build of '/nix/store/pz2w0j0cb9qg6sk30qdnimfmbwfbjhf3-python3.8-IMDbPY-2020.9.25.drv' failed
```

We only need the patch to `imdb/parser/sql/__init__.py`, so I've just manually copied that section over.
