From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: backport patch for musl 1.2.4
Date: Wed, 03 May 2023 15:11:34 +0000
Message-ID: <229673.rc1183828889@nixpkgs.nixlore.dev>
In-Reply-To: <229673.patch.d271e3514110@nixpkgs.nixlore.dev>
References: <229673@nixpkgs.nixlore.dev> <229673.patch.d271e3514110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229673#discussion_r1183828889
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -48,6 +48,12 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./debug-info-from-env.patch
> +
> +    # Backport musl fix
> +    (fetchpatch {
> +      url = "https://sourceware.org/git/?p=binutils-gdb.git;a=patch;h=2e977d9901393ea1bacbe1896af0929e968bc811";

That seems a fix but does this actually related to musl?

Subject: [PATCH] gdbserver/linux-low.cc: Fix a typo in ternary operator
