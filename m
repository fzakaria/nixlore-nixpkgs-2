From: "Alex Winter" <git@alexwinter.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] sdrangel: optional support for sdrplay
Date: Sun, 17 Apr 2022 16:52:04 +0000
Message-ID: <169078.patch.0c4cc9856e22@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078/commits/0c4cc9856e2218864edc8c74b933babde5a1c159
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/sdrangel/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index bff5113ae7d3..204352e4ad40 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -28,6 +28,7 @@
 , qtwebengine
 , qtwebsockets
 , rtl-sdr
+, sdrplay_source ? false, sdrplay
 , serialdv
 , soapysdr-with-plugins
 , uhd
@@ -83,7 +84,8 @@ mkDerivation rec {
     serialdv
     soapysdr-with-plugins
     uhd
-  ];
+  ]
+    ++ lib.optional sdrplay_source sdrplay;
 
   cmakeFlags = [
     "-DDEBUG_OUTPUT=ON"
