From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] tinygltf: add patch for CVE-2022-3008
Date: Wed, 05 Oct 2022 04:11:00 +0000
Message-ID: <194536.patch.0dd5b1983c62@nixpkgs.nixlore.dev>
In-Reply-To: <194536@nixpkgs.nixlore.dev>
References: <194536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194536/commits/0dd5b1983c62166d9ccd43cb0d478f8c1761aa40
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/tinygltf/CVE-2022-3008.patch    | 43 +++++++++++++++++++
 .../libraries/tinygltf/default.nix            |  4 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/libraries/tinygltf/CVE-2022-3008.patch

diff --git a/pkgs/development/libraries/tinygltf/CVE-2022-3008.patch b/pkgs/development/libraries/tinygltf/CVE-2022-3008.patch
new file mode 100644
index 000000000000..8b83ce388f2d
--- /dev/null
+++ b/pkgs/development/libraries/tinygltf/CVE-2022-3008.patch
@@ -0,0 +1,43 @@
+Simple backport of upstream 52ff00a38447f06a17eab1caa2cf0730a119c751
+to apply to 2.5.0. Most of the hunks in that commit are irrelevant
+reformatting. The fix simply needs to make ExpandFilePath return
+its first argument unchanged.
+
+--- a/tiny_gltf.h
++++ b/tiny_gltf.h
+@@ -1602,7 +1612,7 @@ class TinyGLTF {
+ #endif
+ 
+ #elif !defined(__ANDROID__)
+-#include <wordexp.h>
++//#include <wordexp.h>
+ #endif
+ 
+ #if defined(__sparcv9)
+@@ -2610,6 +2618,18 @@ bool FileExists(const std::string &abs_filename, void *) {
+ }
+ 
+ std::string ExpandFilePath(const std::string &filepath, void *) {
++  // https://github.com/syoyo/tinygltf/issues/368
++  //
++  // No file path expansion in built-in FS function anymore, since glTF URI
++  // should not contain tilde('~') and environment variables, and for security
++  // reason(`wordexp`).
++  //
++  // Users need to supply `base_dir`(in `LoadASCIIFromString`,
++  // `LoadBinaryFromMemory`) in expanded absolute path.
++
++  return filepath;
++
++#if 0
+ #ifdef _WIN32
+   // Assume input `filepath` is encoded in UTF-8
+   std::wstring wfilepath = UTF8ToWchar(filepath);
+@@ -2657,6 +2677,7 @@ std::string ExpandFilePath(const std::string &filepath, void *) {
+ 
+   return s;
+ #endif
++#endif
+ }
+ 
+ bool ReadWholeFile(std::vector<unsigned char> *out, std::string *err,
diff --git a/pkgs/development/libraries/tinygltf/default.nix b/pkgs/development/libraries/tinygltf/default.nix
index af9938e3b8a6..cdd6fb91a913 100644
--- a/pkgs/development/libraries/tinygltf/default.nix
+++ b/pkgs/development/libraries/tinygltf/default.nix
@@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Pw4iNJs0bKALVPFBYUJe5/WjHxdffungCKfJFJEpDas=";
   };
 
+  patches = [
+    ./CVE-2022-3008.patch
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   passthru.updateScript = nix-update-script {
