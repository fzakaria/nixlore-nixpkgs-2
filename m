From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rawtherapee: upgrade from version 5.8 to 5.9
Date: Thu, 09 Feb 2023 14:43:58 +0000
Message-ID: <215516.patch.fb81c4fcae1b@nixpkgs.nixlore.dev>
In-Reply-To: <215516@nixpkgs.nixlore.dev>
References: <215516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215516/commits/fb81c4fcae1bbeea42c1b0b72e3f790f5fbc6245
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/rawtherapee/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
index c1f78b1807f0..a5527cf7fec0 100644
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ b/pkgs/applications/graphics/rawtherapee/default.nix
@@ -4,20 +4,19 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "5.8";
+  version = "5.9";
   pname = "rawtherapee";
 
   src = fetchFromGitHub {
     owner = "Beep6581";
     repo = "RawTherapee";
     rev = version;
-    sha256 = "0d644s4grfia6f3k6y0byd5pwajr12kai2kc280yxi8v3w1b12ik";
+    sha256 = "kdctfjss/DHEcaSDPXcmT20wXTwkI8moRX/i/5wT5Hg=";
   };
 
   nativeBuildInputs = [ cmake pkg-config wrapGAppsHook ];
 
-  # This patch is upstream; remove it in 5.9.
-  patches = [ ./fix-6324.patch ]
+  patches = []
   # Disable upstream-enforced bundling on macOS.
   ++ lib.optionals stdenv.isDarwin [ ./do-not-bundle.patch ];
 
