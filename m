From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine: tweak update script; winePackages.stable: 8.0 -> 8.0.1, winePackages.{unstable,staging}: 8.5 -> 8.7
Date: Sun, 23 Apr 2023 21:36:16 +0000
Message-ID: <227785.rc1174656424@nixpkgs.nixlore.dev>
In-Reply-To: <227785.patch.48f1e022c8a9@nixpkgs.nixlore.dev>
References: <227785@nixpkgs.nixlore.dev> <227785.patch.48f1e022c8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227785#discussion_r1174656424
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -105,10 +117,13 @@ in rec {
>    staging = fetchFromGitHub rec {
>      # https://github.com/wine-staging/wine-staging/releases
>      inherit (unstable) version;

Shouldn't we have `version = "8.6.1";` here instead of the `rev` hack below? The way you have it, the Nix version of wine-staging will be 8.6, despite using the 8.6.1 release.

**Edit:** Oh never mind, I just re-read your PR comment about this. Hmm.
