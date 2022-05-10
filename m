From: "Will Young" <lost.networking@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] xcbuildHook -> xcbuild: we can leave usage to make?
Date: Tue, 10 May 2022 19:45:58 +0000
Message-ID: <172376.patch.a95311e6941a@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376/commits/a95311e6941ae89f000c5b7366bd2daf6b882733
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/91.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
index cddf331a30c0..7ceaeb924132 100644
--- a/pkgs/development/interpreters/spidermonkey/91.nix
+++ b/pkgs/development/interpreters/spidermonkey/91.nix
@@ -12,7 +12,7 @@
 , rust-cbindgen
 , rustc
 , which
-, xcbuildHook
+, xcbuild
 , zip
 
 # runtime
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     rustc.llvmPackages.llvm # for llvm-objdump
     which
     zip
-  ] ++ lib.optionals stdenv.isDarwin [ xcbuildHook libobjc ];
+  ] ++ lib.optionals stdenv.isDarwin [ xcbuild libobjc ];
 
   buildInputs = [
     icu
