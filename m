From: "Jack Gerrits" <jackgerrits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Fix build failure with upstream patch
Date: Wed, 09 Nov 2022 16:40:12 +0000
Message-ID: <200407.patch.f7b2ff80eab5@nixpkgs.nixlore.dev>
In-Reply-To: <200407@nixpkgs.nixlore.dev>
References: <200407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200407/commits/f7b2ff80eab5c7e49107ac86a83ce16268638702
X-GitHub-Login: jackgerrits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/machine-learning/vowpal-wabbit/default.nix     | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
index 5418eb063194..b952110f6154 100644
--- a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
+++ b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
@@ -10,6 +10,13 @@ stdenv.mkDerivation rec {
     rev = version;
     sha256 = "sha256-iSsxpeTRZjIhZaYBeoKLHl9j1aBIXWjONmAInmKvU/I=";
   };
+  
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/VowpalWabbit/vowpal_wabbit/commit/0cb410dfc885ca1ecafd1f8a962b481574fb3b82.patch";
+      sha256 = "798246d976932a6e278d071fdff0bff57ba994a3aef58926bbf4e0bf6fa09690";
+    })
+  ];
 
   nativeBuildInputs = [ cmake ];
 
