From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: native aarch64-darwin support
Date: Wed, 05 May 2021 02:56:22 +0000
Message-ID: <115235.rc626225381@nixpkgs.nixlore.dev>
In-Reply-To: <115235.patch.4aa95e33121c@nixpkgs.nixlore.dev>
References: <115235@nixpkgs.nixlore.dev> <115235.patch.4aa95e33121c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115235#discussion_r626225381
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -432,14 +432,16 @@ stdenv.mkDerivation {
>      # Always add -march based on cpu in triple. Sometimes there is a
>      # discrepency (x86_64 vs. x86-64), so we provide an "arch" arg in
>      # that case.
> -    + optionalString ((targetPlatform ? gcc.arch) &&
> +    # TODO: aarch64-darwin has mcpu incompatible with gcc
> +    + optionalString ((targetPlatform ? gcc.arch) && (isClang || !(stdenv.isDarwin && stdenv.isAarch64)) &&

What exactly is the problem here?
