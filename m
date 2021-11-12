From: "George Thomas" <georgefsthomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] droopy: Fix Python 3.9 compatiblity
Date: Fri, 12 Nov 2021 23:44:23 +0000
Message-ID: <145702.patch.74359df6e5cc@nixpkgs.nixlore.dev>
In-Reply-To: <145702@nixpkgs.nixlore.dev>
References: <145702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145702/commits/74359df6e5cc13561205a7d6674574ac0b5d4e77
X-GitHub-Login: georgefst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/droopy/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/droopy/default.nix b/pkgs/applications/networking/droopy/default.nix
index 63afa5ce76f1..60f0a26ebd87 100644
--- a/pkgs/applications/networking/droopy/default.nix
+++ b/pkgs/applications/networking/droopy/default.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation {
       url = "https://patch-diff.githubusercontent.com/raw/stackp/Droopy/pull/30.patch";
       sha256 = "Y6jBraKvVQAiScbvLwezSKeWY3vaAbhaNXEGNaItigQ=";
     })
+    (pkgs.fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/stackp/Droopy/pull/31.patch";
+      sha256 = "1dn8wym9378d8kiz32snvl6cksp7ydrg0c5pgm2mp46nmnz45r6i";
+    })
   ];
 
   nativeBuildInputs = [ wrapPython ];
