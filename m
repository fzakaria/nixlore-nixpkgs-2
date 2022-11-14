From: "Felix Uhl" <felix.uhl@netlight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfsec: fix broken info links and version string
Date: Mon, 14 Nov 2022 09:43:45 +0000
Message-ID: <201157.patch.21ad71c9d39d@nixpkgs.nixlore.dev>
In-Reply-To: <201157@nixpkgs.nixlore.dev>
References: <201157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201157/commits/21ad71c9d39dff64b981c6fd32f01c70be698c62
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #200710. The version string must be prefixed with a v, otherwise
links to information about the findings from tfsec will 404.

(cherry picked from commit c14697d8031feae1f2b4dd399cdcb4783e0925f3)
---
 pkgs/development/tools/analysis/tfsec/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/tfsec/default.nix b/pkgs/development/tools/analysis/tfsec/default.nix
index cd4ba9a80cf9..d3084e448e0d 100644
--- a/pkgs/development/tools/analysis/tfsec/default.nix
+++ b/pkgs/development/tools/analysis/tfsec/default.nix
@@ -15,8 +15,9 @@ buildGoModule rec {
   };
 
   ldflags = [
-    "-s" "-w"
-    "-X github.com/aquasecurity/tfsec/version.Version=${version}"
+    "-s"
+    "-w"
+    "-X github.com/aquasecurity/tfsec/version.Version=v${version}"
     ## not sure if this is needed (https://github.com/aquasecurity/tfsec/blob/master/.goreleaser.yml#L6)
     # "-extldflags '-fno-PIC -static'"
   ];
