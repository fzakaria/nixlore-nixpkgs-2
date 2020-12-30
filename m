From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Unbreak assorted python3 packages
Date: Wed, 30 Dec 2020 02:47:06 +0000
Message-ID: <107903.rc549917300@nixpkgs.nixlore.dev>
In-Reply-To: <107903.patch.1a75fd39405d@nixpkgs.nixlore.dev>
References: <107903@nixpkgs.nixlore.dev> <107903.patch.1a75fd39405d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107903#discussion_r549917300
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clifford/default.nix b/pkgs/development/python-modules/clifford/default.nix
> @@ -21,6 +22,10 @@ buildPythonPackage rec {
>      inherit pname version;
>      sha256 = "ade11b20d0631dfc9c2f18ce0149f1e61e4baf114108b27cfd68e5c1619ecc0c";
>    };
> +  patches = [ (fetchpatch {
> +    url = "https://github.com/pygae/clifford/pull/388.patch";
> +    sha256 = "0pkpwnk0kfdxsbzsxqlqh8kgif17l5has0mg31g3kyp8lncj89b1";
> +  }) ];

do you mind adding a comment and a suggestion in which it can be removed.
```suggestion
  patches = [
    # fix xyz, can be removed  next bump
    (fetchpatch {
      url = "https://github.com/pygae/clifford/pull/388.patch";
     sha256 = "0pkpwnk0kfdxsbzsxqlqh8kgif17l5has0mg31g3kyp8lncj89b1";
    })
  ];
```
