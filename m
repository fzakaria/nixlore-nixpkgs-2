From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taco: init at 02-08-2022_unstable
Date: Fri, 26 May 2023 11:07:49 +0000
Message-ID: <233834.rc1206610515@nixpkgs.nixlore.dev>
In-Reply-To: <233834.patch.a615eb5a75f5@nixpkgs.nixlore.dev>
References: <233834@nixpkgs.nixlore.dev> <233834.patch.a615eb5a75f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233834#discussion_r1206610515
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/taco/default.nix b/pkgs/development/libraries/taco/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    hash = "sha256-PnBocyRLiLALuVS3Gkt/yJeslCMKyK4zdsBI8BFaTSg=";
> +  };
> +
> +  # Remove test cases from cmake build as they violate modern C++ expectations
> +  patches = [ ./taco.patch ];
> +
> +  nativeBuildInputs = [ cmake ];
> +

```suggestion
 buildInputs = lib.optional stdenv.isDarwin llvmPackages.openmp;
```
(or simply disable darwin if it does not work).
