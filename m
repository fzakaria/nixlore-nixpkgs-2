From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Sun, 26 Mar 2023 00:42:24 +0000
Message-ID: <221716.rc1148455213@nixpkgs.nixlore.dev>
In-Reply-To: <221716.rc1148455106@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev> <221716.rc1148455106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#discussion_r1148455213
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> @@ -76,6 +76,17 @@ in stdenv.mkDerivation ({
>      # Override the `http.cainfo` option usually specified in `.cargo/config`.
>      export CARGO_HTTP_CAINFO=${cacert}/etc/ssl/certs/ca-bundle.crt
>  
> +    if grep --pcre2 '^source = "(?!registry)' Cargo.lock; then

perhaps we can just do `^source = "git\+` since we don't really know how to deal with non-git deps anyway?
