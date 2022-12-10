From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/rust: add cargoPurityFlag parameter
Date: Sat, 10 Dec 2022 11:13:21 +0000
Message-ID: <187838.rc1045072453@nixpkgs.nixlore.dev>
In-Reply-To: <187838.rc1045070233@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev> <187838.rc1045070233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838#discussion_r1045072453
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -44,6 +44,11 @@
>  , useNextest ? false
>  , depsExtraArgs ? {}
>  
> +# You must use "--offline" instead of "--frozen" if `Cargo.lock` is
> +# valid-but-outdated, for example when adding a `[patch]` stanza to
> +# `Cargo.toml` without regenerating `Cargo.lock`.

> This lets us do for crate dependencies of a buildRustPackage what we can already do for ordinary packages in nixpkgs -- override a specific dependency throughout all of nixpkgs.

How does that work?
