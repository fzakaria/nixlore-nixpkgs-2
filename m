From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] turso-cli: enable tests, reordering
Date: Thu, 05 Oct 2023 01:01:58 +0000
Message-ID: <259090.patch.37250559790d@nixpkgs.nixlore.dev>
In-Reply-To: <259090@nixpkgs.nixlore.dev>
References: <259090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259090/commits/37250559790d104450693425a49e5833834e9663
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/turso-cli/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
index ef5ebe3dd184..0859e1a362c2 100644
--- a/pkgs/development/tools/turso-cli/default.nix
+++ b/pkgs/development/tools/turso-cli/default.nix
@@ -9,8 +9,6 @@ buildGo121Module rec {
   pname = "turso-cli";
   version = "0.85.3";
 
-  nativeBuildInputs = [ installShellFiles ];
-
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "turso-cli";
@@ -20,6 +18,8 @@ buildGo121Module rec {
 
   vendorHash = "sha256-Hv4CacBrRX2YT3AkbNzyWrA9Ex6YMDPrPvezukwMkTE=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   # Build with production code
   tags = ["prod"];
   # Include version for `turso --version` reporting
@@ -27,6 +27,10 @@ buildGo121Module rec {
     echo "v${version}" > internal/cmd/version.txt
   '';
 
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd turso \
       --bash <($out/bin/turso completion bash) \
@@ -34,9 +38,6 @@ buildGo121Module rec {
       --zsh <($out/bin/turso completion zsh)
   '';
 
-  # Test_setDatabasesCache fails due to /homeless-shelter: read-only file system error.
-  doCheck = false;
-
   meta = with lib; {
     description = "This is the command line interface (CLI) to Turso.";
     homepage = "https://turso.tech";
