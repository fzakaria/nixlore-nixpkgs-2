From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diswall: init at 0.2.0
Date: Mon, 24 Oct 2022 17:04:18 +0000
Message-ID: <187596.rc1003554386@nixpkgs.nixlore.dev>
In-Reply-To: <187596.patch.2072485ad911@nixpkgs.nixlore.dev>
References: <187596@nixpkgs.nixlore.dev> <187596.patch.2072485ad911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187596#discussion_r1003554386
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/diswall/default.nix b/pkgs/applications/networking/diswall/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "diswall";
> +  version = "0.2.0";

https://github.com/dis-works/diswall-rs/commit/0509bf696c5442ccf91cddaeaeb70de9560c85df#diff-94da6253c6e14901145d97aaaa22be83023353976134f4ef9293bf4eb5e257c7R116
Would this even work on NixOS? `/etc/systemd/system` is a symlink to `/nix/store` which is read only.
