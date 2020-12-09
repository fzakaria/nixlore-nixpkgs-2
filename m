From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_compcert:_3.7_=E2=86=92_3.8?=
Date: Wed, 09 Dec 2020 07:27:55 +0000
Message-ID: <106287.rc539068507@nixpkgs.nixlore.dev>
In-Reply-To: <106287.rc538683058@nixpkgs.nixlore.dev>
References: <106287@nixpkgs.nixlore.dev> <106287.rc538683058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106287#discussion_r539068507
X-GitHub-Login: vbgl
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

I guess that the following works: `optionals (param ? patches) param.patches`. But I prefer avoiding the repetition.

These operators are documented in the [nix manual](https://nixos.org/manual/nix/stable/#table-operators).
