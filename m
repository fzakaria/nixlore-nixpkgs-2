From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Sat, 08 May 2021 07:05:31 +0000
Message-ID: <122158.rc628713210@nixpkgs.nixlore.dev>
In-Reply-To: <122158.patch.2f46d77e2806@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.patch.2f46d77e2806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r628713210
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -0,0 +1,104 @@
> +{ fetchgit, fetchurl, lib, runCommand }:

While I like this approach it is a bit of an issue with cargo workspaces that contain more than one crate. I often just hacki in an override mechanism to select output dirs based on a crate name an maintain that.

@alyssais did some work on that issue in a branch of theirs. Perhaps that approach might fit in here.
