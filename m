From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: skip creating additional drv when no patches
Date: Fri, 09 Jun 2023 19:24:49 +0000
Message-ID: <236370.rc1224680194@nixpkgs.nixlore.dev>
In-Reply-To: <236370.patch.52c27352ce96@nixpkgs.nixlore.dev>
References: <236370@nixpkgs.nixlore.dev> <236370.patch.52c27352ce96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236370#discussion_r1224680194
X-GitHub-Login: SuperSandro2000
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

This should probably receive a comment otherwise we might forget what the purpose of the condition was.
