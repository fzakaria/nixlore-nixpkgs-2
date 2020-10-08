From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.46.0 -> 1.47.0
Date: Thu, 08 Oct 2020 17:17:46 +0000
Message-ID: <100038.rc501883875@nixpkgs.nixlore.dev>
In-Reply-To: <100038.patch.75ead1b43a0d@nixpkgs.nixlore.dev>
References: <100038@nixpkgs.nixlore.dev> <100038.patch.75ead1b43a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100038#discussion_r501883875
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -46,6 +46,9 @@ rec {
>          patchelf \
>            --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
>            "$out/bin/rustc"
> +        # rustc bootstrap needs libz

Not sure if it's really necessary, since this will go to staging anyways, but it wouldn't hurt to make sure this is only added for the new versions that need zlib, so that the old versions stay the same and can be cached.
