From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tailer: add version test
Date: Sat, 01 Jul 2023 21:54:32 +0000
Message-ID: <240980.patch.410523b634b6@nixpkgs.nixlore.dev>
In-Reply-To: <240980@nixpkgs.nixlore.dev>
References: <240980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240980/commits/410523b634b6de10369a06b92e4bffd1ed17966e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tailer/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/misc/tailer/default.nix b/pkgs/tools/misc/tailer/default.nix
index 19b7d8423919..f3c4d3545252 100644
--- a/pkgs/tools/misc/tailer/default.nix
+++ b/pkgs/tools/misc/tailer/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, testers
+, tailer
 }:
 
 buildGoModule rec {
@@ -22,6 +24,12 @@ buildGoModule rec {
     "-X=main.version=${version}"
   ];
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = tailer;
+    };
+  };
+
   meta = with lib; {
     description = "A CLI tool to insert lines when command output stops";
     homepage = "https://github.com/hionay/tailer";
