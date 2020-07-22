From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make -nostdinc work as intended
Date: Wed, 22 Jul 2020 17:42:20 +0000
Message-ID: <91974.rc458970022@nixpkgs.nixlore.dev>
In-Reply-To: <91974.rc458953235@nixpkgs.nixlore.dev>
References: <91974@nixpkgs.nixlore.dev> <91974.rc458953235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91974#discussion_r458970022
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -287,7 +287,7 @@ stdenv.mkDerivation {
>      + optionalString (libc != null) (''
>        touch "$out/nix-support/libc-cflags"

So, we could just also `touch $out/nix-support/libc-crt1-cflags` in the same conditional block.
