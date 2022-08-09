From: "cjab" <cjab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-workspaces: init at 0.2.34
Date: Tue, 09 Aug 2022 17:42:47 +0000
Message-ID: <181792.rc941630731@nixpkgs.nixlore.dev>
In-Reply-To: <181792.patch.78f4f959281f@nixpkgs.nixlore.dev>
References: <181792@nixpkgs.nixlore.dev> <181792.patch.78f4f959281f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181792#discussion_r941630731
X-GitHub-Login: cjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-workspaces/default.nix b/pkgs/development/tools/rust/cargo-workspaces/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoSha256 = "sha256-vZyodSxQd89dyaw4lr8vsbNjztXhFVgD0FcBP8KdPss=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  sourceRoot = "source";
> +  cargoRoot = pname;
> +  buildAndTestSubdir = pname;

This repo is a little bit strange in that the Cargo.lock does not live at the root. Also, fixtures used by tests live in the root of the repo which caused some problems running tests. Setting `sourceRoot` and `cargoRoot` seemed to fix the issue for the patch phase but `buildAndTestSubdir` was also required for the build phase and check phases.
