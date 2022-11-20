From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/strings.nix: add meson-related utilities
Date: Sun, 20 Nov 2022 23:16:13 +0000
Message-ID: <201413.rc1027371689@nixpkgs.nixlore.dev>
In-Reply-To: <201413.patch.3b66936599e4@nixpkgs.nixlore.dev>
References: <201413@nixpkgs.nixlore.dev> <201413.patch.3b66936599e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201413#discussion_r1027371689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/muon/default.nix b/pkgs/development/tools/build-managers/muon/default.nix
> @@ -81,14 +81,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>      cmdlineForMuon = lib.concatStringsSep " " [
> -      (muonConditionFlag "static" stdenv.targetPlatform.isStatic)
> -      (muonFeatureFlag "docs" buildDocs)
> -      (muonFeatureFlag "samurai" embedSamurai)
> +      (muonBool "static" stdenv.targetPlatform.isStatic)
> +      (muonEnable "docs" buildDocs)
> +      (muonEnable "samurai" embedSamurai)

```suggestion
      (lib.mesonBool "static" stdenv.targetPlatform.isStatic)
      (lib.mesonEnable "docs" buildDocs)
      (lib.mesonEnable "samurai" embedSamurai)
```
