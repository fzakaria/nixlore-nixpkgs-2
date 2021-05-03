From: "wlib" <wlib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Start drafting an update for audacity: 2.4.2 -> 3.0.2
Date: Mon, 03 May 2021 20:20:43 +0000
Message-ID: <121618.rc625342823@nixpkgs.nixlore.dev>
In-Reply-To: <121618@nixpkgs.nixlore.dev>
References: <121618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121618#discussion_r625342823
X-GitHub-Login: wlib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -110,8 +95,7 @@ stdenv.mkDerivation rec {
>      sratom
>      suil
>      twolame
> -    wxGTK
> -    wxGTK.gtk
> +    import ./wxWidgets-audacity.nix {}

This is probably the part that is giving me the following error:
```
error: while evaluating the attribute 'buildInputs' of the derivation 'audacity-3.0.2' at /my/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:201:11:
cannot coerce the partially applied built-in function 'scopedImport' to a string, at /my/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:201:11
```
