From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Sun, 09 May 2021 08:00:23 +0000
Message-ID: <122158.rc628852164@nixpkgs.nixlore.dev>
In-Reply-To: <122158.rc628713210@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.rc628713210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r628852164
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -0,0 +1,104 @@
> +{ fetchgit, fetchurl, lib, runCommand }:

I think my latest changes should resolve this issue (if I understand it correctly). E.g. using the `rand` crate works, even though it is part of a workspace and uses other dependencies from the workspace (see the added tests).
