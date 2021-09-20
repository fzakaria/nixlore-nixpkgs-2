From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.libarcus: fix build against protobuf 3.18+
Date: Mon, 20 Sep 2021 23:06:19 +0000
Message-ID: <138565.rc712573018@nixpkgs.nixlore.dev>
In-Reply-To: <138565.patch.d9eefb5d67b1@nixpkgs.nixlore.dev>
References: <138565@nixpkgs.nixlore.dev> <138565.patch.d9eefb5d67b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138565#discussion_r712573018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libarcus/default.nix b/pkgs/development/python-modules/libarcus/default.nix
> @@ -13,6 +14,15 @@ buildPythonPackage rec {
> [...]
> +    # https://github.com/Ultimaker/libArcus/issues/121
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/void-linux/void-packages/49c764be44be8a740ae87e20b0dd5f796977f434/srcpkgs/libArcus/patches/protobuf.patch";
> +      sha256 = "1wgsp5jgqvg4nyb2llgzm0gxxrkvp8mzrsck1bmqb53b2scwvkcy";
> +    })
> +  ];
> +
>    disabled = pythonOlder "3.4.0";

```suggestion
  disabled = pythonOlder "3.4";
```
