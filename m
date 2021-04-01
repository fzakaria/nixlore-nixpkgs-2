From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix: add static nix via `pkgs.nixStatic`
Date: Thu, 01 Apr 2021 07:29:29 +0000
Message-ID: <104031.rc605435222@nixpkgs.nixlore.dev>
In-Reply-To: <104031.rc603225566@nixpkgs.nixlore.dev>
References: <104031@nixpkgs.nixlore.dev> <104031.rc603225566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104031#discussion_r605435222
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -93,27 +93,36 @@ in {
> [...]
> +  boost = super.boost.override {
> +    # Don’t use new stdenv for boost because it doesn’t like the
> +    # --disable-shared flag
>      stdenv = super.stdenv;
>    };
> +
> +  curl = super.curl.override {
> +    brotliSupport = false;

@SuperSandro2000, I added a comment about the disabled brotli. Ready to merge?
