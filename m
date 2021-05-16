From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.locationsharinglib: init at 4.1.6
Date: Sun, 16 May 2021 18:15:52 +0000
Message-ID: <123269.rc633121391@nixpkgs.nixlore.dev>
In-Reply-To: <123269.patch.42036b5158a5@nixpkgs.nixlore.dev>
References: <123269@nixpkgs.nixlore.dev> <123269.patch.42036b5158a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123269#discussion_r633121391
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/locationsharinglib/default.nix b/pkgs/development/python-modules/locationsharinglib/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    nose
> +  ];
> +
> +  postPatch = ''
> +    # Requires a .VERSION file
> +    substituteInPlace locationsharinglib/__init__.py \
> +      --replace "from ._version import __version__" "" \
> +      --replace "assert __version__" ""

could we also just do
```suggestion
    echo ${version} > .VERSION
```
