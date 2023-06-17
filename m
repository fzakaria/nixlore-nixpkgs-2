From: "FlafyDev" <flafyarazi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: Separate cache and unwrapped derivations
Date: Sat, 17 Jun 2023 01:25:01 +0000
Message-ID: <238177.patch.32a87a4b8d84@nixpkgs.nixlore.dev>
In-Reply-To: <238177@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177/commits/32a87a4b8d84d70d8b1407834736e117c58b430e
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flutter-unwrapped will now not come with engine artifacts in its cache directory(`$out/bin/cache`).

To specify a different cache directory, set FLUTTER_CACHE_DIR.

Flutter's wrapper now sets FLUTTER_CACHE_DIR to set engine artifacts.

The sh file `$out/bin/internal/shared.sh` runs when launching Flutter and calls `"$FLUTTER_ROOT/bin/cache/` instead of our environment variable `FLUTTER_CACHE_DIR`.
I decided not to patch it since the script doesn't require engine artifacts(which are the only thing not added by the unwrapped derivation), so it shouldn't fail, and patching it will just be harder to maintain.
---
[nixlore: this commit changes 35480 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/32a87a4b8d84d70d8b1407834736e117c58b430e.patch
