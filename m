From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcash: 5.4.2 -> 5.7.0
Date: Thu, 29 Jun 2023 14:06:01 +0000
Message-ID: <229810.rc1246672135@nixpkgs.nixlore.dev>
In-Reply-To: <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
References: <229810@nixpkgs.nixlore.dev> <229810.patch.f0a54a1cf790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229810#discussion_r1246672135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/default.nix b/pkgs/applications/blockchains/zcash/default.nix
> @@ -1,38 +1,102 @@
> [...]
> +        "-L${llvmPackages.libunwind}/lib"
> +        "-lunwind"
> +      ];
> +    }));
> +
> +  boostWithClang = boost.override { stdenv = clangStdenv; };
> +
> +  dbWithClang = db.override { stdenv = clangStdenv; };

```suggestion
  boost' = boost.override { stdenv = clangStdenv; };

  db' = db.override { stdenv = clangStdenv; };
```
