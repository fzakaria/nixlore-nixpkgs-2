From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <stan.pitucha@envato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Debug libfreefare on arm
Date: Tue, 18 Oct 2022 09:59:28 +0000
Message-ID: <196567.patch.ab8a4968cd91@nixpkgs.nixlore.dev>
In-Reply-To: <196567@nixpkgs.nixlore.dev>
References: <196567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196567/commits/ab8a4968cd91765e8638de83148329a47d8599da
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfreefare/0001-check-defines.patch      | 36 +++++++++++++++++++
 .../libraries/libfreefare/default.nix         |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/libraries/libfreefare/0001-check-defines.patch

diff --git a/pkgs/development/libraries/libfreefare/0001-check-defines.patch b/pkgs/development/libraries/libfreefare/0001-check-defines.patch
new file mode 100644
index 000000000000..6c173444b314
--- /dev/null
+++ b/pkgs/development/libraries/libfreefare/0001-check-defines.patch
@@ -0,0 +1,36 @@
+From c215658683598eded810fc30d32af130bffe27f7 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Stanis=C5=82aw=20Pitucha?= <stan.pitucha@envato.com>
+Date: Tue, 18 Oct 2022 20:56:54 +1100
+Subject: [PATCH] check defines
+
+---
+ libfreefare/freefare_internal.h | 13 +++++++++++++
+ 1 file changed, 13 insertions(+)
+
+diff --git a/libfreefare/freefare_internal.h b/libfreefare/freefare_internal.h
+index 26910ed..f313740 100644
+--- a/libfreefare/freefare_internal.h
++++ b/libfreefare/freefare_internal.h
+@@ -41,6 +41,19 @@
+     #define htole32(x) CFSwapInt32HostToLittle(x)
+ #endif
+ 
++#pragma GCC warning "def:"
++#if defined(le16toh)
++#pragma GCC warning "true"
++#else
++#pragma GCC warning "false"
++#endif
++
++#pragma GCC warning "head:"
++#if defined(HAVE_COREFOUNDATION_COREFOUNDATION_H)
++#pragma GCC warning "true"
++#else
++#pragma GCC warning "false"
++#endif
+ #if !defined(le16toh) && defined(HAVE_COREFOUNDATION_COREFOUNDATION_H)
+     #define be16toh(x) CFSwapInt16BigToHost(x)
+     #define htobe16(x) CFSwapInt16HostToBig(x)
+-- 
+2.36.2
+
diff --git a/pkgs/development/libraries/libfreefare/default.nix b/pkgs/development/libraries/libfreefare/default.nix
index 5dd007f59754..1bc818831cbb 100644
--- a/pkgs/development/libraries/libfreefare/default.nix
+++ b/pkgs/development/libraries/libfreefare/default.nix
@@ -12,6 +12,10 @@ stdenv.mkDerivation {
     sha256 = "0r5wfvwgf35lb1v65wavnwz2wlfyfdims6a9xpslf4lsm4a1v8xz";
   };
 
+  patches = [
+    ./0001-check-defines.patch
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libnfc openssl ] ++ lib.optionals stdenv.isDarwin [ libobjc IOKit Security ];
 
