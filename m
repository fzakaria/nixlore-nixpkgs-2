From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boehmgc: disable SOFT_VDB on powerpc64le for version 8.2.2
Date: Mon, 14 Nov 2022 05:02:34 +0000
Message-ID: <199978.rc1021076072@nixpkgs.nixlore.dev>
In-Reply-To: <199978.rc1020915763@nixpkgs.nixlore.dev>
References: <199978@nixpkgs.nixlore.dev> <199978.rc1020915763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199978#discussion_r1021076072
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -30,6 +30,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  # This stanza can be dropped when a release fixes this issue:
> +  #   https://github.com/ivmai/bdwgc/issues/376
> +  # The version is checked with == instead of versionAtLeast so we
> +  # don't forget to disable the fix (and if the next release does
> +  # not fix the problem the test failure will be a reminder to
> +  # extend the set of versions requiring the workaround).
> +  makeFlags = if (stdenv.hostPlatform.isPower64 &&

@AndersonTorres, yeah, that's what I did in https://github.com/NixOS/nixpkgs/pull/199978/commits/06ecc51368bb4181c313dd6fea1bc573b9b9a033.

Unfortunately it causes a 5000+package rebuild because `lib.optionals` evaluates to `[]` when the condition is `false` (rather than evaluating to `null`).  Ofborg puts the red ovals of doom on the PR, and then it gets ignored for a few years...

If you're willing to merge this PR in spite of the mass-rebuild just say so and I'll revert https://github.com/NixOS/nixpkgs/pull/199978/commits/8260aed123ea511cd10fb5a3385fe07cd12d349a.
