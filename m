From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests.trivial: Add emptyFile, emptyDirectory to samples
Date: Sat, 12 Jun 2021 15:37:45 +0000
Message-ID: <126680.patch.c38c5dba10e5@nixpkgs.nixlore.dev>
In-Reply-To: <126680@nixpkgs.nixlore.dev>
References: <126680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126680/commits/c38c5dba10e5a239a4d297c64f4c0a5fd2d5e1b9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/test/sample.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/trivial-builders/test/sample.nix b/pkgs/build-support/trivial-builders/test/sample.nix
index 060be011093a..27aee6b73dbe 100644
--- a/pkgs/build-support/trivial-builders/test/sample.nix
+++ b/pkgs/build-support/trivial-builders/test/sample.nix
@@ -12,4 +12,8 @@ in
   norefs = writeText "hi" "hello";
   helloRef = writeText "hi" "hello ${hello}";
   helloFigletRef = writeText "hi" "hello ${hello} ${figlet}";
+  inherit (pkgs)
+    emptyFile
+    emptyDirectory
+  ;
 }
