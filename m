From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firectl: unstable-2022-07-12 -> 0.2.0
Date: Tue, 28 Mar 2023 11:07:52 +0000
Message-ID: <223556.patch.85613c34bb80@nixpkgs.nixlore.dev>
In-Reply-To: <223556@nixpkgs.nixlore.dev>
References: <223556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223556/commits/85613c34bb80eff6fcfadb86ab1dda5a1707a293
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/firectl/default.nix            | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/virtualization/firectl/default.nix b/pkgs/applications/virtualization/firectl/default.nix
index 64c933a5d325..66ab59e58bd8 100644
--- a/pkgs/applications/virtualization/firectl/default.nix
+++ b/pkgs/applications/virtualization/firectl/default.nix
@@ -1,19 +1,20 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
 
 buildGoModule rec {
   pname = "firectl";
-  # The latest upstream 0.1.0 is incompatible with firecracker
-  # v0.1.0. See issue: https://github.com/firecracker-microvm/firectl/issues/82
-  version = "unstable-2022-07-12";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "firecracker-microvm";
     repo = pname;
-    rev = "ec72798240c0561dea8341d828e8c72bb0cc36c5";
-    sha256 = "sha256-RAl1DaeMR7eYYwqVAvm6nib5gEGaM/t7TR8u1IpqOIM=";
+    rev = "v${version}";
+    hash = "sha256-3MNNgFRq4goWdHFyqWNMAl2K0eKfd03BF05i82FIzNE=";
   };
 
-  vendorSha256 = "sha256-dXAJOifRtzcTyGzUTFu9+daGAlL/5dQSwcjerkZDuKA=";
+  vendorHash = "sha256-rD+QCQKgCZU5ktItV8NYqoyQPR7lk8sutvJwSJxFfZQ=";
 
   doCheck = false;
 
