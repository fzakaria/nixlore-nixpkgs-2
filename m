From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: 0.8.14 -> 0.9.6
Date: Mon, 27 Dec 2021 07:49:24 +0000
Message-ID: <152320.rc775377822@nixpkgs.nixlore.dev>
In-Reply-To: <152320.patch.66404f9d37d1@nixpkgs.nixlore.dev>
References: <152320@nixpkgs.nixlore.dev> <152320.patch.66404f9d37d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152320#discussion_r775377822
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-spellcheck/default.nix b/pkgs/development/tools/rust/cargo-spellcheck/default.nix
> @@ -8,23 +8,25 @@
> [...]
>  
>    buildInputs = lib.optional stdenv.isDarwin Security;
>  
>    LIBCLANG_PATH = "${libclang.lib}/lib";
>  
>    checkFlags = [
>      "--skip checker::hunspell::tests::hunspell_binding_is_sane"
> +    # requires write access to home directory

This shouldn't be a problem, you could specify `HOME=$(mktemp -d)` in `preCheck`.
