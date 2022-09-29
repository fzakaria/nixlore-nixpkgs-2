From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-careful: init at master
Date: Thu, 29 Sep 2022 16:56:32 +0000
Message-ID: <193542.rc983799007@nixpkgs.nixlore.dev>
In-Reply-To: <193542.patch.2bc3a0a632a2@nixpkgs.nixlore.dev>
References: <193542@nixpkgs.nixlore.dev> <193542.patch.2bc3a0a632a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193542#discussion_r983799007
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-careful/default.nix b/pkgs/development/tools/rust/cargo-careful/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "cargo-careful";
> +  version = "master";
> +
> +  src = fetchFromGitHub {
> +    owner = "RalfJung";
> +    repo = "cargo-careful";
> +    rev = "master";

The sha256 will break once more commits are pushed to the master branch. Please read https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming and use a specific commit.
