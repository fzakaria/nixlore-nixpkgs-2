From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Thu, 13 Jan 2022 21:57:03 +0000
Message-ID: <140889.rc784353826@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.8ec9a32829f9@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.8ec9a32829f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r784353826
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/patches/Only-test-external-software-when-all-of-sage-is.patch b/pkgs/applications/science/math/sage/patches/Only-test-external-software-when-all-of-sage-is.patch
> @@ -0,0 +1,46 @@
> [...]
> ++++ b/src/sage/features/sagemath.py
> +@@ -12,7 +12,7 @@ class sagemath_doc_html(StaticFile):
> + 
> +     EXAMPLES::
> + 
> +-        sage: from sage.features.sagemath import sagemath_doc_html
> ++        sage: from sage.features.sagemath import sagemath_doc_html  # optional - sagemath_doc_html
> +         sage: sagemath_doc_html().is_present()  # optional - sagemath_doc_html

Even `dochtml`/`sagemath_doc_html` tests now require context from basic Sage tests (see above). We might be better off hardcoding a few files to run (`src/sage/docs/conf.py`, `src/sage/misc/sagedoc.py`) for the sagedoc checks.
