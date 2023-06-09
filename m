From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: skip creating additional drv when no patches
Date: Fri, 09 Jun 2023 22:01:45 +0000
Message-ID: <236370.rc1224823171@nixpkgs.nixlore.dev>
In-Reply-To: <236370.rc1224680194@nixpkgs.nixlore.dev>
References: <236370@nixpkgs.nixlore.dev> <236370.rc1224680194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236370#discussion_r1224823171
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -878,7 +878,7 @@ rec {
>               ) + "-patched"
>      , patches   ? []
>      , postPatch ? ""
> -    }: stdenvNoCC.mkDerivation {
> +    }: if patches == [ ] && postPatch == "" then src else stdenvNoCC.mkDerivation {

Added comment and rebased off latest master.
