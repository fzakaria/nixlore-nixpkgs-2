From: "Raymen Scholten" <raymenscholten@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Try slimmed down commands
Date: Sat, 09 Apr 2022 12:35:18 +0000
Message-ID: <167989.patch.062ca1e915ec@nixpkgs.nixlore.dev>
In-Reply-To: <167989@nixpkgs.nixlore.dev>
References: <167989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167989/commits/062ca1e915ec2693eb0863a9951cbc722dc04804
X-GitHub-Login: raymens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/stellar-horizon/default.nix   | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/blockchains/stellar-horizon/default.nix b/pkgs/applications/blockchains/stellar-horizon/default.nix
index 4e0810a9c2cc..ac4478141403 100644
--- a/pkgs/applications/blockchains/stellar-horizon/default.nix
+++ b/pkgs/applications/blockchains/stellar-horizon/default.nix
@@ -1,14 +1,14 @@
-#with import <nixpkgs> {};
+with import <nixpkgs> {};
 
-{ lib, stdenv, buildGoModule, fetchFromGitHub }:
+#{ lib, stdenv, buildGoModule, fetchFromGitHub }:
 
-let
-  # A list of binaries to put into separate outputs
-  bins = [
-    "horizon"
-  ];
+#let
+#  # A list of binaries to put into separate outputs
+#  bins = [
+#    "horizon"
+#  ];
 
-in buildGoModule rec {
+buildGoModule rec {
   pname = "stellar-horizon";
   version = "2.16.0";
 
@@ -22,12 +22,12 @@ in buildGoModule rec {
   vendorSha256 = "sha256-Vrfc4nrUjoP2xOXZW1QBBktAQdD1ksCN6Ye86l+Y9Uo=";
   proxyVendor = true;
 
-  outputs = [ "out" ] ++ bins;
+  #outputs = [ "out" ] ++ bins;
 
   # Move binaries to separate outputs and symlink them back to $out
-  postInstall = lib.concatStringsSep "\n" (
-    builtins.map (bin: "mkdir -p \$${bin}/bin && mv $out/bin/${bin} \$${bin}/bin/ && ln -s \$${bin}/bin/${bin} $out/bin/") bins
-  );
+  #postInstall = lib.concatStringsSep "\n" (
+  #  builtins.map (bin: "mkdir -p \$${bin}/bin && mv $out/bin/${bin} \$${bin}/bin/ && ln -s \$${bin}/bin/${bin} $out/bin/") bins
+  #);
 
   ldflags = [ "-X github.com/stellar/go/support/app.version=${version}" ];
 
