From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvBootstrapTools: native aarch64-darwin build
Date: Tue, 03 Jan 2023 15:36:08 +0000
Message-ID: <202347.rc1060701648@nixpkgs.nixlore.dev>
In-Reply-To: <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
References: <202347@nixpkgs.nixlore.dev> <202347.patch.c3693fbfd5a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202347#discussion_r1060701648
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -163,44 +163,33 @@ let
> [...]
> -          };
> -
> -       };
> +              # Lightweight distribution and test
> +              inherit (bootstrap) dist test;
> +              # Test a full stdenv bootstrap from the bootstrap tools definition
> +              # TODO: Re-enable once the new bootstrap-tools are in place.
> +              #inherit (bootstrap.test-pkgs) stdenv;

This will be re-enabled in the follow-up PR that swaps in the new tools.

The change in `bootstrapFiles` means it's unfortunately not possible to test a `stdenv` build in this PR via this attribute. Instead, pull in the follow-up commit from the PR description, then just do `nix-build -A stdenv` (optionally setting `system`).
