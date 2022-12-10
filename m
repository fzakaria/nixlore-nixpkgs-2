From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/rust: add cargoPurityFlag parameter
Date: Sat, 10 Dec 2022 11:09:39 +0000
Message-ID: <187838.rc1045072097@nixpkgs.nixlore.dev>
In-Reply-To: <187838.rc1045070233@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev> <187838.rc1045070233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838#discussion_r1045072097
X-GitHub-Login: ghost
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

Here is what the example usage looks like:

https://github.com/NixOS/nixpkgs/commit/78b4b5bf68d41f412944a2ee846715dfb090d045

This shows what "replace this crate with that crate in *this one package*" looks like:

https://github.com/NixOS/nixpkgs/blob/78b4b5bf68d41f412944a2ee846715dfb090d045/pkgs/applications/networking/irc/tiny/default.nix#L26-L29

I'm working on a more general "replace this crate with that crate in *every* use of `buildRustPackage`".
