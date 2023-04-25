From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trufflehog: add version test
Date: Tue, 25 Apr 2023 14:57:47 +0000
Message-ID: <228152.patch.88045d404c4f@nixpkgs.nixlore.dev>
In-Reply-To: <228152@nixpkgs.nixlore.dev>
References: <228152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228152/commits/88045d404c4f121b367ee5e9423e64974a57d6e9
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/trufflehog/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/security/trufflehog/default.nix b/pkgs/tools/security/trufflehog/default.nix
index fc678bda23a0..1fdfb7e8d45f 100644
--- a/pkgs/tools/security/trufflehog/default.nix
+++ b/pkgs/tools/security/trufflehog/default.nix
@@ -1,6 +1,8 @@
 { lib
 , fetchFromGitHub
 , buildGoModule
+, testers
+, trufflehog
 }:
 
 buildGoModule rec {
@@ -29,6 +31,12 @@ buildGoModule rec {
     rm $out/bin/{generate,snifftest}
   '';
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = trufflehog;
+    };
+  };
+
   meta = with lib; {
     description = "Find credentials all over the place";
     homepage = "https://github.com/trufflesecurity/trufflehog";
