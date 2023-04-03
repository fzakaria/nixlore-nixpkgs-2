From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gotestwaf: 0.3.1 -> 0.4.0
Date: Mon, 03 Apr 2023 19:23:08 +0000
Message-ID: <224518.patch.3a864570ba80@nixpkgs.nixlore.dev>
In-Reply-To: <224518@nixpkgs.nixlore.dev>
References: <224518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224518/commits/3a864570ba808663ea7d7072d6fe9aea93baeeb3
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/wallarm/gotestwaf/compare/v0.3.1...v0.4.0
---
 pkgs/tools/security/gotestwaf/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/gotestwaf/default.nix b/pkgs/tools/security/gotestwaf/default.nix
index 7783cbf4688f..7f16e07299fa 100644
--- a/pkgs/tools/security/gotestwaf/default.nix
+++ b/pkgs/tools/security/gotestwaf/default.nix
@@ -5,16 +5,19 @@
 
 buildGoModule rec {
   pname = "gotestwaf";
-  version = "0.3.1";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "wallarm";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0c627bxx0mlxhc1fsd2k3x1lm5855pl215m88la662d70559z6k8";
+    hash = "sha256-waYX7DMyLW0eSzpFRyiCJQdYLFGaAKSlvGYrdcRfCl4=";
   };
 
-  vendorSha256 = null;
+  vendorHash = null;
+
+  # Some tests require networking as of v0.4.0
+  doCheck = false;
 
   postFixup = ''
     # Rename binary
