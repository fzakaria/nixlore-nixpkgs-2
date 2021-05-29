From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Sat, 29 May 2021 18:42:38 +0000
Message-ID: <124887.rc641971587@nixpkgs.nixlore.dev>
In-Reply-To: <124887.patch.678920b13bed@nixpkgs.nixlore.dev>
References: <124887@nixpkgs.nixlore.dev> <124887.patch.678920b13bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887#discussion_r641971587
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -11,7 +11,7 @@
>  { nixpkgs ? { outPath = (import ../../lib).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; revision = "0000000000000000000000000000000000000000"; }
>  , officialRelease ? false
>    # The platforms for which we build Nixpkgs.
> -, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]
> +, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ]

Nit: While technically not much of a difference (right now) this should probably be in the `limitedSupportedSystems` set. We don't provide "basic" expressions such as GHC just yet on `aarch64-darwin` which really can't be called "supported" in that case. I think this also reflects the current status much better also in regards to the Tiers RFC (which isn't required for adding it here as far as I am concerned).
