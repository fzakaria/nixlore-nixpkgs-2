From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Thu, 13 Jan 2022 21:55:21 +0000
Message-ID: <140889.rc784352747@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.8ec9a32829f9@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.8ec9a32829f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r784352747
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
> @@ -70,11 +70,16 @@ stdenv.mkDerivation rec {
> [...]
> -    # tests) are also run. That is necessary to test dochtml individually. See
> -    # https://trac.sagemath.org/ticket/26110 for an upstream discussion.
> -    # TODO: Determine if it is still necessary.
> -    ./patches/Only-test-py2-py3-optional-tests-when-all-of-sage-is.patch
> +    # Since https://trac.sagemath.org/ticket/32174, some external features are
> +    # marked as "safe" and get auto-detected, in which case the corresponding
> +    # optional tests are executed. We disable auto-detection of safe features if
> +    # we are doctesting with an "--optional" argument which does not include

This continues the tradition of the preexisting patch, but there are only three files that contain `dochtml` tests (now called `sagemath_doc_html`), namely `src/sage/features/sagemath.py`, `src/sage/docs/conf.py` and `src/sage/misc/sagedoc.py`. I even had to cheat to make the first of those three files pass (see the review comment in `Only-test-external-software-when-all-of-sage-is.patch`).
