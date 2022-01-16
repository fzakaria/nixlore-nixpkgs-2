From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Sun, 16 Jan 2022 17:20:54 +0000
Message-ID: <150239.rc785471557@nixpkgs.nixlore.dev>
In-Reply-To: <150239.patch.00af59359fd4@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev> <150239.patch.00af59359fd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#discussion_r785471557
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/tsc/default.nix b/pkgs/applications/editors/emacs/elisp-packages/tsc/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  };
> +
> +  tsc-dyn = buildRustPackage {
> +    inherit version;
> +    inherit src;
> +
> +    pname = "tsc-dyn";
> +    commit = version;

I might be mistaken but I don't think `buildRustPackage` uses a `commit` arg? (here is the [definition](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-package/default.nix))
