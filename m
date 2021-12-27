From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replace: use CC from environment variable
Date: Mon, 27 Dec 2021 11:56:22 +0000
Message-ID: <152337.patch.262f850b8802@nixpkgs.nixlore.dev>
In-Reply-To: <152337@nixpkgs.nixlore.dev>
References: <152337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152337/commits/262f850b8802459b38868b90f909f2ac05a46c0c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/replace/default.nix    |  2 +-
 pkgs/tools/text/replace/makefile.patch | 11 +++++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/text/replace/makefile.patch

diff --git a/pkgs/tools/text/replace/default.nix b/pkgs/tools/text/replace/default.nix
index a0873d1c8d2b..7d8e7be75453 100644
--- a/pkgs/tools/text/replace/default.nix
+++ b/pkgs/tools/text/replace/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   preInstall = "mkdir -p \$out/share/man";
   postInstall = "mv \$out/bin/replace \$out/bin/replace-literal";
 
-  patches = [./malloc.patch];
+  patches = [ ./malloc.patch ./makefile.patch ];
 
   meta = {
     homepage = "https://replace.richardlloyd.org.uk/";
diff --git a/pkgs/tools/text/replace/makefile.patch b/pkgs/tools/text/replace/makefile.patch
new file mode 100644
index 000000000000..9154a8196925
--- /dev/null
+++ b/pkgs/tools/text/replace/makefile.patch
@@ -0,0 +1,11 @@
+--- a/Makefile	2021-11-29 16:32:12.292438858 +0800
++++ b/Makefile	2021-11-29 16:32:02.695427703 +0800
+@@ -19,7 +19,7 @@
+ ifeq ($(OS),Linux)
+ 
+ # Linux C compiler flags
+-CC = cc
++CC ?= cc
+ CFLAGS_SOURCE = -D_GNU_SOURCE
+ # -D_BSD_SOURCE -D_POSIX_SOURCE
+ CFLAGS = $(COMMON_GCC_FLAGS) $(CFLAGS_SOURCE) 
