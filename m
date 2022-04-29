From: "tilcreator" <tilcreator@tc-j.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] physlock: muennich v13 -> menglishca 2020-07-28
Date: Fri, 29 Apr 2022 22:31:55 +0000
Message-ID: <170948.patch.8aa4974f37a3@nixpkgs.nixlore.dev>
In-Reply-To: <170948@nixpkgs.nixlore.dev>
References: <170948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170948/commits/8aa4974f37a3740c4dee26eb8fc5bce6471a690d
X-GitHub-Login: TilCreator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/physlock/default.nix     | 12 ++++++++----
 .../physlock/fix_options_struct.patch           | 17 +++++++++++++++++
 2 files changed, 25 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/misc/screensavers/physlock/fix_options_struct.patch

diff --git a/pkgs/misc/screensavers/physlock/default.nix b/pkgs/misc/screensavers/physlock/default.nix
index b5e9ba8d2b6a..f1b935fe1bb8 100644
--- a/pkgs/misc/screensavers/physlock/default.nix
+++ b/pkgs/misc/screensavers/physlock/default.nix
@@ -1,17 +1,21 @@
 { lib, stdenv, fetchFromGitHub, pam, systemd }:
 
 stdenv.mkDerivation rec {
-  version = "13";
+  version = "2020-07-28";
   pname = "physlock";
   src = fetchFromGitHub {
-    owner = "muennich";
+    owner = "menglishca";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "1mz4xxjip5ldiw9jgfq9zvqb6w10bcjfx6939w1appqg8f521a7s";
+    rev = "9618016bee86c7af6121f96b4a54e85d8a49d3d1";
+    sha256 = "sha256-VzwT2aAflmjTWJMxJYQAH/jas/WOljgvrBDXP/bZ7ZU=";
   };
 
   buildInputs = [ pam systemd ];
 
+  patches = [
+    ./fix_options_struct.patch
+  ];
+
   preConfigure = ''
     substituteInPlace Makefile \
       --replace "-m 4755 -o root -g root" ""
diff --git a/pkgs/misc/screensavers/physlock/fix_options_struct.patch b/pkgs/misc/screensavers/physlock/fix_options_struct.patch
new file mode 100644
index 000000000000..77ff413507eb
--- /dev/null
+++ b/pkgs/misc/screensavers/physlock/fix_options_struct.patch
@@ -0,0 +1,17 @@
+diff --git a/physlock.h b/physlock.h
+index 5d17111..9a3a7ea 100644
+--- a/physlock.h
++++ b/physlock.h
+@@ -58,11 +58,10 @@ typedef struct options_s {
+ 	int staggered;
+ 	int username;
+ 	const char *prompt;
+-	char issue_file[];
+ 	int no_auth;
+-	const char *prompt;
+ 	const char *command_before;
+ 	const char *command_after;
++	char issue_file[];
+ } options_t;
+ 
+ extern const options_t *options;
