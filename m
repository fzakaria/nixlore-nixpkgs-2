From: "Wesley Jr" <dev@wesleyjrz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lukesmithxyz-bible-kjv: move to misc/kjv
Date: Tue, 24 Jan 2023 14:14:13 +0000
Message-ID: <212434.patch.bbcbc2529ce1@nixpkgs.nixlore.dev>
In-Reply-To: <212434@nixpkgs.nixlore.dev>
References: <212434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212434/commits/bbcbc2529ce1f6e073f0ec529cbaf717ad21837e
X-GitHub-Login: wesleyjrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/kjv/lukesmithxyz-kjv.nix             | 29 +++++++++++++++++++
 .../misc/lukesmithxyz-bible/kjv.nix           | 29 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 30 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix
 delete mode 100644 pkgs/applications/misc/lukesmithxyz-bible/kjv.nix

diff --git a/pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix b/pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix
new file mode 100644
index 000000000000..7cec6c592235
--- /dev/null
+++ b/pkgs/applications/misc/kjv/lukesmithxyz-kjv.nix
@@ -0,0 +1,29 @@
+{ lib
+, gawk
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lukesmithxyz-bible-kjv";
+  version = "unstable-2022-06-01";
+
+  src = fetchFromGitHub {
+    owner = "lukesmithxyz";
+    repo = "kjv";
+    rev = "1b675c0396806a2a3d134c51fd11d9fed8ea3dc5";
+    hash = "sha256-ii5SGZmO99VYbKdebfEbN3rL7LLSSQ0jm5mGqX2G3o0=";
+  };
+
+  buildInputs = [ gawk ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description = "Read the Word of God from your terminal + Apocrypha";
+    homepage = "https://lukesmith.xyz/articles/command-line-bibles";
+    license = licenses.unlicense;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.wesleyjrz ];
+  };
+}
diff --git a/pkgs/applications/misc/lukesmithxyz-bible/kjv.nix b/pkgs/applications/misc/lukesmithxyz-bible/kjv.nix
deleted file mode 100644
index 7cec6c592235..000000000000
--- a/pkgs/applications/misc/lukesmithxyz-bible/kjv.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, gawk
-, stdenv
-, fetchFromGitHub
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lukesmithxyz-bible-kjv";
-  version = "unstable-2022-06-01";
-
-  src = fetchFromGitHub {
-    owner = "lukesmithxyz";
-    repo = "kjv";
-    rev = "1b675c0396806a2a3d134c51fd11d9fed8ea3dc5";
-    hash = "sha256-ii5SGZmO99VYbKdebfEbN3rL7LLSSQ0jm5mGqX2G3o0=";
-  };
-
-  buildInputs = [ gawk ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  meta = with lib; {
-    description = "Read the Word of God from your terminal + Apocrypha";
-    homepage = "https://lukesmith.xyz/articles/command-line-bibles";
-    license = licenses.unlicense;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.wesleyjrz ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0e2d4afa6a1..c6178f6beed0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3363,7 +3363,7 @@ with pkgs;
 
   kjv = callPackage ../applications/misc/kjv { };
 
-  lukesmithxyz-bible-kjv = callPackage ../applications/misc/lukesmithxyz-bible/kjv.nix { };
+  lukesmithxyz-bible-kjv = callPackage ../applications/misc/kjv/lukesmithxyz-kjv.nix { };
 
   luigi = callPackage ../applications/networking/cluster/luigi { };
 
