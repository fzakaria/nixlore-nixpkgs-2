From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: Provide overrideAttrs
Date: Tue, 13 Apr 2021 15:07:08 +0000
Message-ID: <119332.rc612535015@nixpkgs.nixlore.dev>
In-Reply-To: <119332.patch.0f44576d4632@nixpkgs.nixlore.dev>
References: <119332@nixpkgs.nixlore.dev> <119332.patch.0f44576d4632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119332#discussion_r612535015
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -17,132 +17,140 @@
> [...]
> -  passthru = { inherit cargoDeps; } // (args.passthru or {});
> -
> -  meta = {
> -    # default to Rust's platforms
> -    platforms = rustc.meta.platforms;
> -  } // meta;
> -})
> +  self =

This change would definitely make `overrideAttrs` more intuitive.

I wonder if it wouldn't be nicer to do this in `make-rust-platform.nix`. Doesn't destroy `git blame` and avoids having weird non-canonical formatting for Nix implementation details here.

Also, this would be an API change, since someone may rely on the existing behavior, so this change should be documented in the release notes.
