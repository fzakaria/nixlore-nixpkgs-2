From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pappl: set PAPPL_SOCKDIR for NixOS compatibility
Date: Wed, 04 May 2022 10:13:34 +0000
Message-ID: <171515.patch.86838183abfd@nixpkgs.nixlore.dev>
In-Reply-To: <171515@nixpkgs.nixlore.dev>
References: <171515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171515/commits/86838183abfd78269419ad120f57fbdb73bb790c
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...in-Configure-PAPPL_SOCKDIR-for-NixOS.patch | 25 +++++++++++++++++++
 pkgs/applications/printing/pappl/default.nix  |  4 +++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/printing/pappl/0001-config.h.in-Configure-PAPPL_SOCKDIR-for-NixOS.patch

diff --git a/pkgs/applications/printing/pappl/0001-config.h.in-Configure-PAPPL_SOCKDIR-for-NixOS.patch b/pkgs/applications/printing/pappl/0001-config.h.in-Configure-PAPPL_SOCKDIR-for-NixOS.patch
new file mode 100644
index 000000000000..d8794e6a4a74
--- /dev/null
+++ b/pkgs/applications/printing/pappl/0001-config.h.in-Configure-PAPPL_SOCKDIR-for-NixOS.patch
@@ -0,0 +1,25 @@
+From d36ff8efa2bcc14580c6c98d654dfe578ff8651f Mon Sep 17 00:00:00 2001
+From: ckie <git-525ff67@ckie.dev>
+Date: Wed, 4 May 2022 11:21:09 +0300
+Subject: [PATCH] config.h.in: Configure PAPPL_SOCKDIR for NixOS
+
+---
+ config.h.in | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/config.h.in b/config.h.in
+index 828aaf5..7ff4a24 100644
+--- a/config.h.in
++++ b/config.h.in
+@@ -18,7 +18,7 @@
+ 
+ 
+ // Location of PAPPL domain socket (when run as root)
+-#define PAPPL_SOCKDIR		"/usr/local/var/run"
++#define PAPPL_SOCKDIR		"/run"
+ 
+ 
+ // Location of CUPS config files
+-- 
+2.35.1
+
diff --git a/pkgs/applications/printing/pappl/default.nix b/pkgs/applications/printing/pappl/default.nix
index be109ef1a6ef..ea1f28dd4a00 100644
--- a/pkgs/applications/printing/pappl/default.nix
+++ b/pkgs/applications/printing/pappl/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-m9tGD1SN15dxBiqYcEWFC+YfZXGsflrKaIhdeznt3r8=";
   };
 
+  patches = [
+    ./0001-config.h.in-Configure-PAPPL_SOCKDIR-for-NixOS.patch
+  ];
+
   outputs = [ "out" "dev" ];
 
   nativeBuildInputs = [
