From: "Will Young" <lost.networking@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] libiconv needed in rebuilding cargo-packages
Date: Tue, 10 May 2022 19:45:59 +0000
Message-ID: <172376.patch.fa52c92066e2@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376/commits/fa52c92066e2ac3e5ed2953c8a1d0162abbaac61
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/91.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
index 7ceaeb924132..2d363f138561 100644
--- a/pkgs/development/interpreters/spidermonkey/91.nix
+++ b/pkgs/development/interpreters/spidermonkey/91.nix
@@ -5,6 +5,7 @@
 # build time
 , buildPackages
 , cargo
+, libiconv
 , m4
 , perl
 , pkg-config
@@ -45,7 +46,7 @@ stdenv.mkDerivation rec {
     rustc.llvmPackages.llvm # for llvm-objdump
     which
     zip
-  ] ++ lib.optionals stdenv.isDarwin [ xcbuild libobjc ];
+  ] ++ lib.optionals stdenv.isDarwin [ xcbuild libobjc libiconv ];
 
   buildInputs = [
     icu
