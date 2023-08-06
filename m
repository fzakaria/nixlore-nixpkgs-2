From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elinks: always disable perl due to upstream issue with perl 5.38.0
Date: Sun, 06 Aug 2023 17:01:23 +0000
Message-ID: <247547.patch.d422749e3e1a@nixpkgs.nixlore.dev>
In-Reply-To: <247547@nixpkgs.nixlore.dev>
References: <247547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247547/commits/d422749e3e1a2fef68bb80a100e17427ce835259
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/elinks/default.nix            | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/elinks/default.nix b/pkgs/applications/networking/browsers/elinks/default.nix
index 7cdd76e52fde..021bfc5f3e48 100644
--- a/pkgs/applications/networking/browsers/elinks/default.nix
+++ b/pkgs/applications/networking/browsers/elinks/default.nix
@@ -4,7 +4,16 @@
 , # Incompatible licenses, LGPLv3 - GPLv2
   enableGuile        ? false,                                         guile ? null
 , enablePython       ? false,                                         python ? null
-, enablePerl         ? (!stdenv.isDarwin) && (stdenv.hostPlatform == stdenv.buildPlatform), perl ? null
+# Original enablePerl value was:
+# (!stdenv.isDarwin) && (stdenv.hostPlatform == stdenv.buildPlatform)
+# Since perl 5.38.0, we experience this issue:
+# https://github.com/rkd77/elinks/issues/256
+#
+# Using perl536 doesn't make the build fail, but we prefer not depend on perl
+# when we are not aware of the features that this dependency enables -
+# upstream's manual mentions the word `perl` only once.
+, enablePerl         ? false
+, perl ? null
 # re-add javascript support when upstream supports modern spidermonkey
 }:
 
