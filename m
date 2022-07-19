From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools: add pbzx and tbd tools on x86_64-darwin
Date: Tue, 19 Jul 2022 02:04:27 +0000
Message-ID: <181550.rc923995008@nixpkgs.nixlore.dev>
In-Reply-To: <181550.rc923268704@nixpkgs.nixlore.dev>
References: <181550@nixpkgs.nixlore.dev> <181550.rc923268704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181550#discussion_r923995008
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -105,16 +105,16 @@ in rec {
>        mkdir $out/include
>        cp -rd ${llvmPackages.libcxx.dev}/include/c++     $out/include
>  
> -      ${lib.optionalString targetPlatform.isAarch64 ''
> -        # copy .tbd assembly utils

For what it's worth, I intended for `rewrite-tbd` to replace `print-reexports`. `print-reexports` only prints the list of re-exported things and uses shell to implement whatever logic is required. `rewrite-tbd` does mapping of exact matches and prefixes as well as checking that everything referred to is in the nix store.
