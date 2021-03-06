From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trustme: skip disallowed w+x test on aarch64-darwin
Date: Sat, 06 Mar 2021 14:21:54 +0000
Message-ID: <115226.rc588887749@nixpkgs.nixlore.dev>
In-Reply-To: <115226.patch.af8164fba257@nixpkgs.nixlore.dev>
References: <115226@nixpkgs.nixlore.dev> <115226.patch.af8164fba257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115226#discussion_r588887749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trustme/default.nix b/pkgs/development/python-modules/trustme/default.nix
> @@ -32,8 +33,12 @@ buildPythonPackage rec {
>      futures
>    ];
>  
> +  # aarch64-darwin forbids W+X memory, but this tests depends on it:
> +  # * https://github.com/pyca/pyopenssl/issues/873
> +  pytestFlags = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) "-k 'not test_pyopenssl_end_to_end'";

This is a bit unrelated but can we convert this into pytestCheckHook and set disabledTests instead?
