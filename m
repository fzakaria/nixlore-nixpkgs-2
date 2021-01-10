From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catboost: init at 0.24.4
Date: Sun, 10 Jan 2021 13:08:11 +0000
Message-ID: <108186.rc554565250@nixpkgs.nixlore.dev>
In-Reply-To: <108186.patch.ef19c4d18174@nixpkgs.nixlore.dev>
References: <108186@nixpkgs.nixlore.dev> <108186.patch.ef19c4d18174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108186#discussion_r554565250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +        url = "https://github.com/catboost/catboost/pull/1528.patch";
> +        sha256 = "sha256-fNGucHxsSDFRLk3hFH7rm+zzTdDpY9/QjRs8K+AzVvo=";
> +      };
> +    in [
> +      ./nix-support.patch
> +      formatPatch
> +    ];
> +  postPatch = "cd catboost/python-package";

```suggestion
  patches = [
    ./nix-support.patch
    (fetchpatch {
      name = "format.patch";
      url = "https://github.com/catboost/catboost/pull/1528.patch";
      sha256 = "sha256-fNGucHxsSDFRLk3hFH7rm+zzTdDpY9/QjRs8K+AzVvo=";
    };)
  ];

```
