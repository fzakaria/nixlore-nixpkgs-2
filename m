From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Mon, 26 Jul 2021 19:29:52 +0000
Message-ID: <131271.rc676884800@nixpkgs.nixlore.dev>
In-Reply-To: <131271.patch.17db5e42f5d2@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.patch.17db5e42f5d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r676884800
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/krunner-pass/default.nix b/pkgs/tools/security/krunner-pass/default.nix
> @@ -1,6 +1,6 @@
>  { mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, extra-cmake-modules
>  , kauth, krunner
> -, pass, pass-otp ? null }:
> +, pass }:

This is one case where this PR actually finds a bug in nixpkgs: This expression was previously called with both `pass` and `pass-otp`, however the latter of which is just an alias of the former with an extension:
https://github.com/NixOS/nixpkgs/blob/b27f145c81e181723304cb7c2972f025b5d5e775/pkgs/top-level/aliases.nix#L556

CI however checks that aliases aren't used by not including them in the scope. The fact that this expression used `? null` allowed it to get around the CI check, because then just the default of `null` was used!

This is notably the only package that is getting rebuilt, and possibly this change breaks the package, depending on which `pass` took priority beforehand.
