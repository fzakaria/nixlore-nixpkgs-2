From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust.lib.envVars: clean up unnecessary variables
Date: Sun, 22 Oct 2023 10:46:50 +0000
Message-ID: <260167.rc1367881573@nixpkgs.nixlore.dev>
In-Reply-To: <260167.patch.fab20ea4fe07@nixpkgs.nixlore.dev>
References: <260167@nixpkgs.nixlore.dev> <260167.patch.fab20ea4fe07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260167#discussion_r1367881573
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/lib/default.nix b/pkgs/build-support/rust/lib/default.nix
> @@ -124,23 +124,7 @@ rec {
> [...]
> -    # situations where targetPackages is irrelevant
> -    # targetPackages.stdenv.cc is often simply wrong.  We must omit
> -    # the following lines when rustTargetPlatform collides with
> -    # rustHostPlatform.
> -    + lib.optionalString (rustTargetPlatform != rustHostPlatform) ''
> -      "CC_${toRustTargetForUseInEnvVars stdenv.targetPlatform}=${ccForTarget}" \
> -      "CXX_${toRustTargetForUseInEnvVars stdenv.targetPlatform}=${cxxForTarget}" \
> -      "CARGO_TARGET_${toRustTargetForUseInEnvVars stdenv.targetPlatform}_LINKER=${ccForTarget}" \

I'm really sure there was some obscure case that needed this (the `CARGO_TARGET_${targetPlatform}_LINKER`) variable, but it was super-weird.  I think it had to do with setup hooks using python that used maturin that used Rust.

I can try to find the exact case that needs it.
