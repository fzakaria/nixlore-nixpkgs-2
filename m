From: "Matthew Robbetts" <mrobbetts@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ravenna-lkm: 1.14 -> 1.14+
Date: Sun, 30 Jul 2023 23:33:47 +0000
Message-ID: <246268.patch.f45d5f7b1b9f@nixpkgs.nixlore.dev>
In-Reply-To: <246268@nixpkgs.nixlore.dev>
References: <246268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246268/commits/f45d5f7b1b9f96c9169e709cc070e00b9c9defd0
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/ravenna-alsa-lkm-bondagit/default.nix      | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/ravenna-alsa-lkm-bondagit/default.nix b/pkgs/os-specific/linux/ravenna-alsa-lkm-bondagit/default.nix
index 6bdc974c6cdb..5659e22a2741 100644
--- a/pkgs/os-specific/linux/ravenna-alsa-lkm-bondagit/default.nix
+++ b/pkgs/os-specific/linux/ravenna-alsa-lkm-bondagit/default.nix
@@ -3,13 +3,19 @@
 stdenv.mkDerivation rec {
   name = "ravenna-alsa-lkm_${version}_${kernel.version}";
 
-  version = "1.14";
+  version = "1.14+";
 
   src = fetchFromGitHub {
     owner = "bondagit";
     repo = "ravenna-alsa-lkm";
-    rev = "7e3b67f35f7733fc7abc0bba53450ef9ca66785e";
-    sha256 = "sha256-iYZLnBsNLMwNlPk9lC0UUHoGyaPwqfN8z6nAGTMfpYA=";
+/*
+    # 1.14. Works nicely with linux-6.14
+    #rev = "7e3b67f35f7733fc7abc0bba53450ef9ca66785e";
+    #sha256 = "sha256-iYZLnBsNLMwNlPk9lC0UUHoGyaPwqfN8z6nAGTMfpYA=";
+*/
+    # Include fixes for linux-6.15
+    rev = "e1ecd6a3f998396ee3066c3ff8fa4f246a560144";
+    hash = "sha256-VF19IviTPAIL+7sHKSkPRvxpE/aPPc0XJ4XcpMz5Efw=";
   };
 
   hardeningDisable = [ "pic" ];
