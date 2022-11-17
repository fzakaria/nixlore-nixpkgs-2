From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfs: allow building with pthread support
Date: Thu, 17 Nov 2022 17:37:58 +0000
Message-ID: <194443.rc1025495208@nixpkgs.nixlore.dev>
In-Reply-To: <194443.rc1016515059@nixpkgs.nixlore.dev>
References: <194443@nixpkgs.nixlore.dev> <194443.rc1016515059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194443#discussion_r1025495208
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfs/default.nix b/pkgs/development/libraries/libnfs/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, enableMultithreading ? false }:

@SuperSandro2000 

Thanks for the review.

> Do we need the option at all? If not we might as well remove it.

Enabling multi-threading by default adds a bunch of conditions here and there and is not enabled by library's author by default for performance reasons. But I think the performance difference, if any, should be negligible. So let me redo the PR and enable `pthread` support by default.
