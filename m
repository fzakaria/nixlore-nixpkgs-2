From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: start deprecating non-list cmakeFlags
Date: Mon, 04 Jul 2022 18:14:47 +0000
Message-ID: <180067.rc913194669@nixpkgs.nixlore.dev>
In-Reply-To: <180067.patch.3173c3b6b61c@nixpkgs.nixlore.dev>
References: <180067@nixpkgs.nixlore.dev> <180067.patch.3173c3b6b61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180067#discussion_r913194669
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -342,19 +356,6 @@ else let
>        outputHashAlgo = attrs.outputHashAlgo or "sha256";
>        outputHashMode = attrs.outputHashMode or "recursive";
>      } // lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
> -      cmakeFlags =

Heh, in this diff it looks like it was previously only applied when cross-compiling? Am I missing something here?
