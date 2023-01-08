From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Update pkgs/applications/video/glaxnimate/default.nix
Date: Sun, 08 Jan 2023 10:59:11 +0000
Message-ID: <209669.patch.4e5af6bd28e2@nixpkgs.nixlore.dev>
In-Reply-To: <209669@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669/commits/4e5af6bd28e2a3cb9f74c9c7aa800db42a7fb123
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: tricktron <tgagnaux@gmail.com>
---
 pkgs/applications/video/glaxnimate/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
index c5483c2874f8..b81ed92c95ca 100644
--- a/pkgs/applications/video/glaxnimate/default.nix
+++ b/pkgs/applications/video/glaxnimate/default.nix
@@ -39,6 +39,10 @@ stdenv.mkDerivation rec {
     qttools
   ];
 
+passthru.tests.version = testers.testVersion {
+    package = glaxnimate;
+    command = "glaxnimate --version";
+  };
   meta = with lib; {
     homepage = "https://gitlab.com/mattbas/glaxnimate";
     description = "Simple vector animation program.";
