From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.teleport: 7.3.0 -> 8.0.6
Date: Thu, 16 Dec 2021 12:07:07 +0000
Message-ID: <150964.patch.96bcfa52ed65@nixpkgs.nixlore.dev>
In-Reply-To: <150964@nixpkgs.nixlore.dev>
References: <150964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150964/commits/96bcfa52ed6540aaece4faf44bab099866780250
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/terraform-providers/teleport/default.nix   | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix b/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
index 733d15408746..8544ac260bfd 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
@@ -1,17 +1,19 @@
-{ lib, fetchFromGitHub, buildGoModule }:
+{ lib, fetchFromGitHub, buildGoModule, teleport }:
 
 buildGoModule rec {
   pname = "terraform-provider-teleport";
-  version = "7.3.0";
+  version = "8.0.6";
 
   src = fetchFromGitHub {
     owner = "gravitational";
     repo = "teleport-plugins";
     rev = "v${version}";
-    sha256 = "19zn78nn64gc0nm7ycblzi4549a0asql07pfxvrphi6s9fjr5m3y";
+    sha256 = "1rhvpbw4dga256dp2cr5f912d2j7rh8pd1v88dlgq3mmw8n5c7vy";
   };
   vendorSha256 = null;
 
+  checkInputs = [ teleport ];
+
   sourceRoot = "source/terraform";
 
   # Terraform allow checking the provider versions, but this breaks
@@ -23,7 +25,7 @@ buildGoModule rec {
   passthru.provider-source-address = "gravitational.com/teleport/teleport";
 
   meta = with lib; {
-    description = "Provider for managing resources in Teleport, a SSH CA management suite";
+    description = "Provider for managing resources in Teleport access plane";
     homepage = "https://github.com/gravitational/teleport-plugins";
     license = licenses.asl20;
     maintainers = with maintainers; [ justinas ];
