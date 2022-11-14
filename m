From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boehmgc: disable SOFT_VDB on powerpc64le for version 8.2.2
Date: Mon, 14 Nov 2022 13:30:59 +0000
Message-ID: <199978.rc1021546862@nixpkgs.nixlore.dev>
In-Reply-To: <199978.rc1020915763@nixpkgs.nixlore.dev>
References: <199978@nixpkgs.nixlore.dev> <199978.rc1020915763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199978#discussion_r1021546862
X-GitHub-Login: AndersonTorres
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

Given that it is just a fixup for a specific target, I till not touch such a wasp nest.
