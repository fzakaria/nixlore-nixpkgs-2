From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_compcert:_3.7_=E2=86=92_3.8?=
Date: Tue, 08 Dec 2020 18:14:36 +0000
Message-ID: <106287.rc538683058@nixpkgs.nixlore.dev>
In-Reply-To: <106287.patch.1e902bd22cf1@nixpkgs.nixlore.dev>
References: <106287@nixpkgs.nixlore.dev> <106287.patch.1e902bd22cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106287#discussion_r538683058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/compcert/default.nix b/pkgs/development/compilers/compcert/default.nix
> @@ -1,36 +1,52 @@
> [...]
> -      sha256 = "0n8qrba70x8f422jdvq9ddgsx6avf2dkg892g4ldh3jiiidyhspy";
> -    })
> -   (fetchpatch {
> -      url = "https://github.com/AbsInt/CompCert/commit/5e29f8b5ba9582ecf2a1d0baeaef195873640607.patch";
> -      sha256 = "184nfdgxrkci880lkaj5pgnify3plka7xfgqrgv16275sqppc5hc";
> -    })
> -  ];
> +  patches = param.patches or [];

```suggestion
  patches = stdenv.lib.optionals param.patches;
```
