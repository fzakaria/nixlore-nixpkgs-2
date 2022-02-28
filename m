From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Mon, 28 Feb 2022 14:49:03 +0000
Message-ID: <151479.rc815956155@nixpkgs.nixlore.dev>
In-Reply-To: <151479.rc815902511@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.rc815902511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r815956155
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,38 @@
> +{ pkgs, lib, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "psst";
> +  version = "0.1.0";
> +  buildAndTestSubdir = "psst-gui";

Yes. The repository is a crago workespace with multiple crates. The `psst-gui` subdirectory contains the actual binary project. The `buildAndTestSubdir` tells cargo which which directory to build.

https://github.com/jpochyla/psst/tree/master/psst-gui
