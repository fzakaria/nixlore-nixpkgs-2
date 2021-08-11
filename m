From: "ribose-jeffreylau" <ribose-jeffreylau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnp: 0.15.1 -> 0.15.2
Date: Wed, 11 Aug 2021 03:16:28 +0000
Message-ID: <133366.rc686460812@nixpkgs.nixlore.dev>
In-Reply-To: <133366.rc685973646@nixpkgs.nixlore.dev>
References: <133366@nixpkgs.nixlore.dev> <133366.rc685973646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133366#discussion_r686460812
X-GitHub-Login: ribose-jeffreylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
> @@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
>      "-DDOWNLOAD_RUBYRNP=off"
>    ];
>  
> -  nativeBuildInputs = [ asciidoctor cmake gnupg gtest pkg-config python3 ];
> +  nativeBuildInputs = [ asciidoctor cmake gnupg gtest pkg-config python3 git ];

This is an issue that was introduced recently.  [There's a ticket tracking it.](https://github.com/rnpgp/rnp/issues/1579)  We hope to have it taken out by next version.

Maybe we can add a patch, as you suggest, so it can build successfully without git.
