From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goawk: 1.16.0 -> 1.17.1
Date: Tue, 10 May 2022 07:55:40 +0000
Message-ID: <172301.patch.f4499924a414@nixpkgs.nixlore.dev>
In-Reply-To: <172301@nixpkgs.nixlore.dev>
References: <172301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172301/commits/f4499924a414bebad35725815f589ed223108ef8
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also while here unskip the tests which are passing now
---
 pkgs/tools/text/goawk/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/text/goawk/default.nix b/pkgs/tools/text/goawk/default.nix
index 19c8e516e969..a73ef561a8aa 100644
--- a/pkgs/tools/text/goawk/default.nix
+++ b/pkgs/tools/text/goawk/default.nix
@@ -2,24 +2,18 @@
 
 buildGoModule rec {
   pname = "goawk";
-  version = "1.16.0";
+  version = "1.17.1";
 
   src = fetchFromGitHub {
     owner = "benhoyt";
     repo = "goawk";
     rev = "v${version}";
-    sha256 = "sha256-ALzCcSZHnzidj4tQzZWXT8WDPIE147KWbn7n1JHCTRE=";
+    sha256 = "sha256-aZc9HxTbC+u6JnJixSjcKUipwzkwq8DpaJuQv4spXDY=";
   };
 
   vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
 
   postPatch = ''
-    substituteInPlace goawk_test.go \
-      --replace "TestCommandLine" "SkipCommandLine" \
-      --replace "TestDevStdout" "SkipDevStdout" \
-      --replace "TestFILENAME" "SkipFILENAME" \
-      --replace "TestWildcards" "SkipWildcards"
-
     substituteInPlace interp/interp_test.go \
       --replace "TestShellCommand" "SkipShellCommand"
   '';
