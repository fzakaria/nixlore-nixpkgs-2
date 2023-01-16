From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 12:51:07 +0000
Message-ID: <206995.rc1071206569@nixpkgs.nixlore.dev>
In-Reply-To: <206995.patch.e539c148f39d@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.patch.e539c148f39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071206569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -164,11 +213,14 @@ in buildPythonPackage rec {
>      ninja
>      pybind11
>      removeReferencesTo
> -  ] ++ lib.optionals cudaSupport [ cudatoolkit_joined ];
> +  ] ++ lib.optionals cudaSupport [ cudatoolkit_joined ]
> +    ++ lib.optionals rocmSupport [ rocmtoolkit_joined ];

```suggestion
  ] ++ lib.optional cudaSupport cudatoolkit_joined
    ++ lib.optional rocmSupport rocmtoolkit_joined;
```
