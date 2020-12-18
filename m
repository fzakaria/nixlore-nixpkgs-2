From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Fri, 18 Dec 2020 00:27:47 +0000
Message-ID: <107077.rc545494014@nixpkgs.nixlore.dev>
In-Reply-To: <107077.rc544752736@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev> <107077.rc544752736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r545494014
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unused/default.nix b/pkgs/development/tools/unused/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, rustPackages_1_45, cmake }:
> +rustPackages_1_45.rustPlatform.buildRustPackage rec {

it fails because its internal crate [`project_configuration` uses `rust-yaml`](https://github.com/unused-code/unused/blob/507ac5bf748f10ea25127031eb31e5fe58683004/crates/project_configuration/Cargo.toml#L11) which does not build with rust 1.48.0 https://github.com/chyh1990/yaml-rust/pull/157
