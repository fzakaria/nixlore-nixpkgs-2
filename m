From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 06 Jan 2024 10:26:00 +0000
Message-ID: <234651.rc1443686004@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.bbdf8601bcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1443686004
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,89 @@
> [...]
> +As mentioned in the beginning of this part, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of such function, typically named `finalAttrs`, is expected to be the final state of the attribute set.
> +A build helper like this is said to accept **fixed-point arguments**.
> +
> +As [`stdenv.mkDerivation`'s support of fixed-point arguments](#mkderivation-recursive-attributes) was first included in the Nixpkgs release 22.05, `mkDerivation`-style build helpers don't always come with such support yet.
> +
> +## Defining a build helper with `lib.extendMkDerivation` {#sec-build-helper-extendMkDerivation}
> +
> +The Nixpkgs library function [`lib.customisation.extendMkDerivation`](#function-library-lib.customisation.extendMkDerivation) can be used to define a build helper supporting fixed-point arguments from an existing one with such support. It can also bring fixed-point argument support to existing builders as a wrapper around the original definition.

I found this a bit ambiguous, or at least hard to be sure I understood it correctly.  Is this equivalent, and do you also find it easier to follow?
```suggestion
The Nixpkgs library function [`lib.customisation.extendMkDerivation`](#function-library-lib.customisation.extendMkDerivation) modifies a build helper by providing new default arguments, which can depend on the final arguments passed to the original function (typically called `finalAttrs`) and the arguments passed to the new helper (called `args` below).
The new build helper produced by `extendMkDerivation` supports fixed-point arguments, so `extendMkDerivation helper {}` can be used to add fixed-point support to a build helper without otherwise modifying it
```
