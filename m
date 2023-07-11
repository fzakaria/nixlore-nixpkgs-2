From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sish: add version test
Date: Tue, 11 Jul 2023 13:39:48 +0000
Message-ID: <242841.patch.b3842c2439dc@nixpkgs.nixlore.dev>
In-Reply-To: <242841@nixpkgs.nixlore.dev>
References: <242841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242841/commits/b3842c2439dc36152a8a01165964fdd9074f9596
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sish/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/networking/sish/default.nix b/pkgs/tools/networking/sish/default.nix
index cdd670f3156a..0bcf6bff9431 100644
--- a/pkgs/tools/networking/sish/default.nix
+++ b/pkgs/tools/networking/sish/default.nix
@@ -1,6 +1,8 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, testers
+, sish
 }:
 
 buildGoModule rec {
@@ -24,6 +26,12 @@ buildGoModule rec {
     "-X=github.com/antoniomika/sish/cmd.Version=${version}"
   ];
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = sish;
+    };
+  };
+
   meta = with lib; {
     description = "HTTP(S)/WS(S)/TCP Tunnels to localhost";
     homepage = "https://github.com/antoniomika/sish";
