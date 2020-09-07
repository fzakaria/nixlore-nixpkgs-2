From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] androidndkPkgs: Take version from underlying package
Date: Mon, 07 Sep 2020 19:09:19 +0000
Message-ID: <97387.patch.7cac79b3adc2@nixpkgs.nixlore.dev>
In-Reply-To: <97387@nixpkgs.nixlore.dev>
References: <97387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97387/commits/7cac79b3adc20cbf4e94bec35d7f8f9e6535de96
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can now do this, so let's.
---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index 04420370ff1c..995789b8c1ba 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -53,7 +53,9 @@ in
 
 rec {
   # Misc tools
-  binaries = runCommand "ndk-gcc-binutils" {
+  binaries = runCommand "ndk-toolchain-binutils" {
+    pname = "ndk-toolchain-binutils";
+    inherit (androidndk) version;
     isClang = true; # clang based cc, but bintools ld
     nativeBuildInputs = [ makeWrapper ];
     propagatedBuildInputs = [ androidndk ];
