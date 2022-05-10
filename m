From: "Will Young" <lost.networking@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] xcbuild needed on darwin
Date: Tue, 10 May 2022 19:45:55 +0000
Message-ID: <172376.patch.f51492fd6672@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376/commits/f51492fd66722b6bdda8195ca23248dd1aaef801
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/91.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
index dfa7e16575a1..98e4dcbeed52 100644
--- a/pkgs/development/interpreters/spidermonkey/91.nix
+++ b/pkgs/development/interpreters/spidermonkey/91.nix
@@ -12,6 +12,7 @@
 , rust-cbindgen
 , rustc
 , which
+, xcbuildHook
 , zip
 
 # runtime
@@ -43,7 +44,12 @@ stdenv.mkDerivation rec {
     rustc.llvmPackages.llvm # for llvm-objdump
     which
     zip
+<<<<<<< HEAD
   ];
+=======
+    m4
+  ] ++ lib.optionals stdenv.isDarwin [ xcbuildHook ];
+>>>>>>> a199edf1da3 (xcbuild needed on darwin)
 
   buildInputs = [
     icu
