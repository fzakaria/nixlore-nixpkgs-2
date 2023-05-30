From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 30 May 2023 21:56:20 +0000
Message-ID: <234651.rc1210862548@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1210862548
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/builders.chapter.md b/doc/builders/builders.chapter.md
> @@ -0,0 +1,42 @@
> [...]
> +
> +`stdenv.mkDerivation` is the most widely used builder, which is also the base of many other builders. It defaults to a workflow based on C and Makefile, but offers various options to customize parts of the builds. It's usage is See [](#sec-using-stdenv) for its usage in detail.
> +
> +There's no uniform standard about the input type of the builders. The trivial builders tends to have various input types for convenience, but language- or framework-specific builders tends to follow the style of `stdenv.mkDerivation`, which accepts an attribute set or a fixed-point function of attribute set.
> +
> +## Recursive attribute support in buirders {#sec-builders-recursive}
> +
> +The builder that accepts a fixed-point function is known to support recursive attributes. As [`stdenv.mkDerivation`'s support of recursive attributes](#mkderivation-recursive-attributes) was first included in the Nixpkgs release 22.05, `mkDerivation`-style buirders don't nessesarily support recursive attributes.

```suggestion
A builder that accepts a fixed-point function is said to support recursive attributes.
As [`stdenv.mkDerivation`'s support of recursive attributes](#mkderivation-recursive-attributes) was first included in the Nixpkgs release 22.05, `mkDerivation`-style builders don't necessarily support recursive attributes yet.
```

I agree with @robert hat using the term "fixed-point function" does not help users understanding what's going on, and while I did not highlight it in the other review comments, I'd support replacing the phrasing by something like "builders taking a function as argument".
