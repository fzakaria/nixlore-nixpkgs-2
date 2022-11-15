From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.trustme: Fix enabled tests on darwin
Date: Tue, 15 Nov 2022 22:04:05 +0000
Message-ID: <200717.rc1023302539@nixpkgs.nixlore.dev>
In-Reply-To: <200717.patch.a56ecf201e0f@nixpkgs.nixlore.dev>
References: <200717@nixpkgs.nixlore.dev> <200717.patch.a56ecf201e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200717#discussion_r1023302539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trustme/default.nix b/pkgs/development/python-modules/trustme/default.nix
> @@ -35,10 +41,15 @@ buildPythonPackage rec {
> [...]
>    # aarch64-darwin forbids W+X memory, but this tests depends on it:
>    # * https://github.com/pyca/pyopenssl/issues/873
> -  disabledTests = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +  disabledTests = lib.optionals isAarch64Darwin [
>      "test_pyopenssl_end_to_end"
>    ];
>  
> +  postPatch = lib.optionalString isAarch64Darwin ''

```suggestion
  postPatch = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
```
