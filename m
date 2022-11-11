From: "Felix Uhl" <felix.uhl@netlight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfsec: fix broken info links and version string
Date: Fri, 11 Nov 2022 15:27:54 +0000
Message-ID: <200716.patch.c14697d8031f@nixpkgs.nixlore.dev>
In-Reply-To: <200716@nixpkgs.nixlore.dev>
References: <200716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200716/commits/c14697d8031feae1f2b4dd399cdcb4783e0925f3
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #200710. The version string must be prefixed with a v, otherwise
links to information about the findings from tfsec will 404.
---
 pkgs/development/tools/analysis/tfsec/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/tfsec/default.nix b/pkgs/development/tools/analysis/tfsec/default.nix
index 89f23062692a..1127e6323de5 100644
--- a/pkgs/development/tools/analysis/tfsec/default.nix
+++ b/pkgs/development/tools/analysis/tfsec/default.nix
@@ -17,7 +17,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/aquasecurity/tfsec/version.Version=${version}"
+    "-X github.com/aquasecurity/tfsec/version.Version=v${version}"
     ## not sure if this is needed (https://github.com/aquasecurity/tfsec/blob/master/.goreleaser.yml#L6)
     # "-extldflags '-fno-PIC -static'"
   ];
