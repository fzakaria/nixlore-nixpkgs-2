From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vsmtp: 2.1.1 -> 2.2.1
Date: Mon, 03 Apr 2023 01:38:35 +0000
Message-ID: <224424.patch.0b4c7a3d4103@nixpkgs.nixlore.dev>
In-Reply-To: <224424@nixpkgs.nixlore.dev>
References: <224424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224424/commits/0b4c7a3d4103829e4da3e90066e4d2bd5a514895
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/viridIT/vsmtp/compare/v2.1.1...v2.2.1
---
 pkgs/servers/mail/vsmtp/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mail/vsmtp/default.nix b/pkgs/servers/mail/vsmtp/default.nix
index 63447dffb309..a6fc770cf5e0 100644
--- a/pkgs/servers/mail/vsmtp/default.nix
+++ b/pkgs/servers/mail/vsmtp/default.nix
@@ -8,19 +8,25 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "vsmtp";
-  version = "2.1.1";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "viridIT";
     repo = "vsmtp";
     rev = "v${version}";
-    hash = "sha256-iyjtSeus1gctylYfXAEqpwZNPg/KU/lXv82Wi0h5mAM=";
+    hash = "sha256-dRw5Q6bejaAJCnoR9j2wBU+L+p1pk1Tnxtm0WcRyOaY=";
   };
 
-  cargoHash = "sha256-N4cxAFAFtYnd1/wdomm0VYosDY5uy+0z9pRGThSMbG4=";
+  cargoHash = "sha256-RYHn9kZZApgXWTExAHl9ZnCsuvqnnb67unmvd4Pnwz0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
+  buildFeatures = [
+    "telemetry"
+    "journald"
+    "syslog"
+  ];
+
   # tests do not run well in the nix sandbox
   doCheck = false;
 
