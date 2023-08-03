From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctest: fix build with clang 16
Date: Thu, 03 Aug 2023 20:20:39 +0000
Message-ID: <243547.rc1283678547@nixpkgs.nixlore.dev>
In-Reply-To: <243547.patch.8bde04060ae8@nixpkgs.nixlore.dev>
References: <243547@nixpkgs.nixlore.dev> <243547.patch.8bde04060ae8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243547#discussion_r1283678547
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/doctest/default.nix b/pkgs/development/libraries/doctest/default.nix
> @@ -11,6 +11,15 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-hotO6QVpPn8unYTaQHFgi40A3oLUd++I3aTe293e4Aw=";
>    };
>  
> +  patches = [
> +    # Suppress unsafe buffer usage warnings with clang 16, which are treated as errors due to `-Werror`.
> +    # https://github.com//doctest/doctest/pull/768

PR link should be included in the comment, added.
