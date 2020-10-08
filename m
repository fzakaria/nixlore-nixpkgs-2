From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.46.0 -> 1.47.0
Date: Thu, 08 Oct 2020 17:29:27 +0000
Message-ID: <100038.rc501890959@nixpkgs.nixlore.dev>
In-Reply-To: <100038.rc501883875@nixpkgs.nixlore.dev>
References: <100038@nixpkgs.nixlore.dev> <100038.rc501883875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100038#discussion_r501890959
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -46,6 +46,9 @@ rec {
>          patchelf \
>            --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
>            "$out/bin/rustc"
> +        # rustc bootstrap needs libz

added a `stdenv.lib.versionAtLeast` for that
