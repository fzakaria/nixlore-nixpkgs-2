From: "Jos van Bakel" <jos@codeaddict.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlangR22 and R23: upgrade wxGTK to 3.1
Date: Mon, 20 Jul 2020 09:52:04 +0000
Message-ID: <93522.patch.0cfeaa5d8be1@nixpkgs.nixlore.dev>
In-Reply-To: <93522@nixpkgs.nixlore.dev>
References: <93522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93522/commits/0cfeaa5d8be1bba6a6709fe3a38210aca74664d5
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/beam-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 84d2a4e31169..cfafa1cb4671 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -1,4 +1,4 @@
-{ callPackage, wxGTK30, openssl_1_0_2 }:
+{ callPackage, wxGTK30, wxGTK31, openssl_1_0_2 }:
 
 rec {
   lib = callPackage ../development/beam-modules/lib.nix {};
@@ -17,7 +17,7 @@ rec {
 
     # R23
     erlangR23 = lib.callErlang ../development/interpreters/erlang/R23.nix {
-      wxGTK = wxGTK30;
+      wxGTK = wxGTK31;
       # Can be enabled since the bug has been fixed in https://github.com/erlang/otp/pull/2508
       parallelBuild = true;
     };
@@ -30,7 +30,7 @@ rec {
 
     # R22
     erlangR22 = lib.callErlang ../development/interpreters/erlang/R22.nix {
-      wxGTK = wxGTK30;
+      wxGTK = wxGTK31;
       # Can be enabled since the bug has been fixed in https://github.com/erlang/otp/pull/2508
       parallelBuild = true;
     };
