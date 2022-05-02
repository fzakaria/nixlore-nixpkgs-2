From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <viraptor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stripe-cli: add bash completion
Date: Mon, 02 May 2022 11:18:34 +0000
Message-ID: <171239.patch.18ed6186fea6@nixpkgs.nixlore.dev>
In-Reply-To: <171239@nixpkgs.nixlore.dev>
References: <171239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171239/commits/18ed6186fea68fda2eefaa0f4f906c23dc6f3a40
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/stripe-cli/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/stripe-cli/default.nix b/pkgs/tools/admin/stripe-cli/default.nix
index e3241aacab69..63ffd261739d 100644
--- a/pkgs/tools/admin/stripe-cli/default.nix
+++ b/pkgs/tools/admin/stripe-cli/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
 
 buildGoModule rec {
   pname = "stripe-cli";
@@ -11,12 +11,18 @@ buildGoModule rec {
     sha256 = "sha256-TP366SozSNfxUGYXIOObfIul0BhQtIGQYZLwH/TPFs0=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   vendorSha256 = "sha256-1c+YtfRy1ey0z117YHHkrCnpb7g+DmM+LR1rjn1YwMQ=";
 
   subPackages = [
     "cmd/stripe"
   ];
 
+  postInstall = ''
+    installShellCompletion stripe-completion.bash
+  '';
+
   meta = with lib; {
     homepage = "https://stripe.com/docs/stripe-cli";
     description = "A command-line tool for Stripe";
