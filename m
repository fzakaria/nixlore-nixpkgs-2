From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_compcert:_3.7_=E2=86=92_3.8?=
Date: Tue, 08 Dec 2020 19:17:58 +0000
Message-ID: <106287.rc538739398@nixpkgs.nixlore.dev>
In-Reply-To: <106287.rc538683058@nixpkgs.nixlore.dev>
References: <106287@nixpkgs.nixlore.dev> <106287.rc538683058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106287#discussion_r538739398
X-GitHub-Login: thoughtpolice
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

Note that this suggestion does not correctly evaluate: `stdenv.lib.optionals` takes two arguments, not one, so this would actually cause an eval error. Furthermore, if we assume that was fixed, `x.f or [ ]` and `optionals b x.f` are not equivalent anyway &mdash; `x.f` evaluates to an error if the field `f` does not exist in attrset `x`, while `x.f or y` will return `y` in that case, and so the proposed change would *still* cause an eval error. So I think the original patch is just fine.
