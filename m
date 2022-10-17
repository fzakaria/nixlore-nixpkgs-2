From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comical: add darwin support
Date: Mon, 17 Oct 2022 12:15:11 +0000
Message-ID: <195792.rc996985701@nixpkgs.nixlore.dev>
In-Reply-To: <195792.rc996459596@nixpkgs.nixlore.dev>
References: <195792@nixpkgs.nixlore.dev> <195792.rc996459596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195792#discussion_r996985701
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/comical/default.nix b/pkgs/applications/graphics/comical/default.nix
> @@ -9,18 +9,31 @@ stdenv.mkDerivation rec {
> [...]
> +    zlib
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    Cocoa
> +  ];
> +
> +  makeFlags = [
> +    "prefix=${placeholder "out"}"
> +  ] ++ lib.optionals stdenv.isDarwin [

`CC=cc` does work. Updated the commit.
