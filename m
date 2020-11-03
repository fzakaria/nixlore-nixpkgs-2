From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Tue, 03 Nov 2020 22:08:03 +0000
Message-ID: <102668.rc516983892@nixpkgs.nixlore.dev>
In-Reply-To: <102668.patch.8301ae9f7b67@nixpkgs.nixlore.dev>
References: <102668@nixpkgs.nixlore.dev> <102668.patch.8301ae9f7b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668#discussion_r516983892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymd4c/default.nix b/pkgs/development/python-modules/pymd4c/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.4.6.0b1";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "07s3arn85ri92im6x3ipljdmrxmpik7irs06i6lm17j1x6j9841d";
> +  };
> +  nativeBuildInputs = [ pkgs.pkgconfig ];
> +  propagatedBuildInputs =
> +    [ md4c python3Packages.pkgconfig ];

don't import from other python package sets, or else you get will python38 packages in a python37 package.
```suggestion
  propagatedBuildInputs = [ md4c pkgconfig ];
```
