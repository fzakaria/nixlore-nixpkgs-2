From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] hackage2nix: don't update to haskell-language-server 1.x yet
Date: Fri, 26 Feb 2021 23:02:19 +0000
Message-ID: <114517.patch.01d0057d797d@nixpkgs.nixlore.dev>
In-Reply-To: <114517@nixpkgs.nixlore.dev>
References: <114517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114517/commits/01d0057d797d1ee7822d2e67bf49a3ae5a103020
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all required dependencies have been released to Hackage yet.
---
 .../haskell-modules/configuration-hackage2nix.yaml  | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 19878f47b91a..ca8b927cc174 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -73,11 +73,14 @@ default-package-overrides:
   # gi-gdkx11-4.x requires gtk-4.x, which is still under development and
   # not yet available in Nixpkgs
   - gi-gdkx11 < 4
-  - ghcide < 0.7.4 # for hls 0.9.0
-  - hls-explicit-imports-plugin < 0.1.0.1 # for hls 0.9.0
-  - hls-plugin-api < 0.7.1.0 # for hls 0.9.0
-  - hls-retrie-plugin < 0.1.1.1 # for hls 0.9.0
-
+  # Don't update yet to remain compatible with haskell-language-server-0.9.0.
+  - ghcide < 0.7.4
+  - hls-class-plugin < 1
+  - hls-explicit-imports-plugin < 0.1.0.1
+  - hls-haddock-comments-plugin < 1
+  - hls-plugin-api < 0.7.1.0
+  - hls-retrie-plugin < 0.1.1.1
+  - hls-tactics-plugin < 1
   # Stackage Nightly 2021-03-01
   - abstract-deque ==0.3
   - abstract-par ==0.3.3
