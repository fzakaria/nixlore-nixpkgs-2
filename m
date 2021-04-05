From: "Kira Bruneau" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.xpadneo: 0.8.4 -> 0.9
Date: Mon, 05 Apr 2021 22:40:11 +0000
Message-ID: <118632.patch.692482d18823@nixpkgs.nixlore.dev>
In-Reply-To: <118632@nixpkgs.nixlore.dev>
References: <118632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118632/commits/692482d18823b9ba2b9f264500ab94747c07c5ed
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xpadneo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/xpadneo/default.nix b/pkgs/os-specific/linux/xpadneo/default.nix
index e0e2bcc21d9b..f921a7647a8a 100644
--- a/pkgs/os-specific/linux/xpadneo/default.nix
+++ b/pkgs/os-specific/linux/xpadneo/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xpadneo";
-  version = "0.8.4";
+  version = "0.9";
 
   src = fetchFromGitHub {
     owner = "atar-axis";
     repo = pname;
     rev = "v${version}";
-    sha256 = "113xa2mxs2hc4fpjdk3jhhchy81kli6jxdd6vib7zz61n10cjb85";
+    sha256 = "1f146snbjkr3dgg3g1dav4q2621560zg5ixsip2wsvp7wfvahnhy";
   };
 
   setSourceRoot = ''
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     # Set kernel module version
-    substituteInPlace hid-xpadneo.c \
+    substituteInPlace version.h \
       --subst-var-by DO_NOT_CHANGE ${version}
   '';
 
