From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.trustme: Fix enabled tests on darwin
Date: Tue, 15 Nov 2022 22:04:28 +0000
Message-ID: <200717.rc1023302798@nixpkgs.nixlore.dev>
In-Reply-To: <200717.patch.a56ecf201e0f@nixpkgs.nixlore.dev>
References: <200717@nixpkgs.nixlore.dev> <200717.patch.a56ecf201e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200717#discussion_r1023302798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trustme/default.nix b/pkgs/development/python-modules/trustme/default.nix
> @@ -11,6 +11,11 @@
>  , idna
>  }:
>  
> +let
> +  isAarch64Darwin = stdenv.isDarwin && stdenv.isAarch64;
> +
> +in
> +

```suggestion
```
Despite this being longer we usually do not add extra variables.
