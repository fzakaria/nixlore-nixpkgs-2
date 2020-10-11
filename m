From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.46.0 -> 1.47.0
Date: Sun, 11 Oct 2020 20:57:20 +0000
Message-ID: <100038.rc502964941@nixpkgs.nixlore.dev>
In-Reply-To: <100038.rc501883875@nixpkgs.nixlore.dev>
References: <100038@nixpkgs.nixlore.dev> <100038.rc501883875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100038#discussion_r502964941
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -46,6 +46,9 @@ rec {
>          patchelf \
>            --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
>            "$out/bin/rustc"
> +        # rustc bootstrap needs libz

@Kloenk I think @petabyteboy means making that itself comment be outside all string literals so that it doesn't force rebuilds.

That sounds to me like general good practice that I would agree with.
