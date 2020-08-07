From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] joypixels: Reword license acceptance warning
Date: Fri, 07 Aug 2020 20:20:22 +0000
Message-ID: <94892.patch.0da946eac82c@nixpkgs.nixlore.dev>
In-Reply-To: <94892@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892/commits/0da946eac82c2373d75f1cadf1a18dd2b908d191
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/joypixels/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
index c32611962541..ab05cee885da 100644
--- a/pkgs/data/fonts/joypixels/default.nix
+++ b/pkgs/data/fonts/joypixels/default.nix
@@ -42,7 +42,15 @@ assert !acceptLicense -> throw ''
     - ${joypixels-license-appendix.fullName} [2]
 
   You can express acceptance by setting acceptLicense to true in your
-  configuration (configuration.nix or config.nix):
+  configuration. Note that this is not a free license so it requires allowing
+  unfree licenses.
+
+  configuration.nix:
+    nixpkgs.config.allowUnfree = true;
+    nixpkgs.config.joypixels.acceptLicense = true;
+  
+  config.nix:
+    allowUnfree = true;
     joypixels.acceptLicense = true;
 
   [1]: ${joypixels-free-license.url}
