From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craft-fonts: 0-unstable-2026-10-25 -> 0-unstable-2026-11-15
Date: Sun, 13 Dec 2026 11:36:45 +0000
Message-ID: <601496.rc4903784905@nixpkgs.nixlore.dev>
In-Reply-To: <601496.patch.747afddae606@nixpkgs.nixlore.dev>
References: <601496@nixpkgs.nixlore.dev> <601496.patch.747afddae606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601496#discussion_r4903784905
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-fonts/package.nix b/pkgs/by-name/cr/craft-fonts/package.nix
> @@ -25,6 +25,7 @@ stdenvNoCC.mkDerivation {
>    # so mirror upstream's tree here, symlinking to the fonts installFonts installed
>    # instead of copying them, so each font only exists once in $out.
>    postInstall = ''
> +    install -Dm644 -t "$out/share/doc/craft-fonts" ATTRIBUTION.md LICENSE-MIT LICENSE-APACHE

As far as I understand, we don't need to include licence files in the output derivation, as it is already covered in the `meta.licence` attribute
