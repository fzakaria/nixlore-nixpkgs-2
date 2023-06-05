From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] berglas: fix version
Date: Mon, 05 Jun 2023 02:31:15 +0000
Message-ID: <235999.patch.1db6ed088587@nixpkgs.nixlore.dev>
In-Reply-To: <235999@nixpkgs.nixlore.dev>
References: <235999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235999/commits/1db6ed088587a8783fed13fcb9870960e456a99e
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/berglas/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/admin/berglas/default.nix b/pkgs/tools/admin/berglas/default.nix
index 113a98b5650f..97c7cbacba0f 100644
--- a/pkgs/tools/admin/berglas/default.nix
+++ b/pkgs/tools/admin/berglas/default.nix
@@ -38,6 +38,12 @@ buildGoModule rec {
 
   vendorHash = "sha256-qcFS07gma7GVxhdrYca0E6rcczNcZmU8JcjjcpEaxp0=";
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/GoogleCloudPlatform/berglas/internal/version.Version=${version}"
+  ];
+
   postPatch = skipTestsCommand;
 
   meta = with lib; {
