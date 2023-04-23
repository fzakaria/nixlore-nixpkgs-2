From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine: tweak update script; winePackages.stable: 8.0 -> 8.0.1, winePackages.{unstable,staging}: 8.5 -> 8.7
Date: Sun, 23 Apr 2023 21:50:30 +0000
Message-ID: <227785.rc1174658056@nixpkgs.nixlore.dev>
In-Reply-To: <227785.rc1174656424@nixpkgs.nixlore.dev>
References: <227785@nixpkgs.nixlore.dev> <227785.rc1174656424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227785#discussion_r1174658056
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -105,10 +117,13 @@ in rec {
>    staging = fetchFromGitHub rec {
>      # https://github.com/wine-staging/wine-staging/releases
>      inherit (unstable) version;

What if we changed the problematic assert to check that the versions are equal *or* `lib.hasPrefix "${lib.getVersion wineUnstable}." patch.version`? That might be closer to the true meaning of staging versions.
