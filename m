From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs/top-level/release: enable cache for all (reasonably) insecure packages
Date: Sat, 20 May 2023 14:22:50 +0000
Message-ID: <233028.patch.b6dac4f61b51@nixpkgs.nixlore.dev>
In-Reply-To: <233028@nixpkgs.nixlore.dev>
References: <233028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233028/commits/b6dac4f61b514b37b7a555bb46abf940ce7678f5
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an alternative approach to the insecure package issue, we enable by default caching for all of them.

According to vcunat, the rebuild count is the following:
```
    493 x86_64-darwin
    662 x86_64-linux
```

We manually put `hydraPlatforms = [ ];` on highly dangerous and expensive to build packages
which are what we consider unreasonably insecure packages.
---
 pkgs/top-level/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 8888371aa062..e534be786c8e 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -16,7 +16,7 @@
   # Strip most of attributes when evaluating to spare memory usage
 , scrubJobs ? true
   # Attributes passed to nixpkgs. Don't build packages marked as unfree.
-, nixpkgsArgs ? { config = { allowUnfree = false; inHydra = true; }; }
+, nixpkgsArgs ? { config = { allowUnfree = false; allowInsecurePredicate = x: true; inHydra = true; }; }
 }:
 
 with import ./release-lib.nix { inherit supportedSystems scrubJobs nixpkgsArgs; };
