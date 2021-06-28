From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats: use runCommandLocal
Date: Mon, 28 Jun 2021 21:13:21 +0000
Message-ID: <128557.patch.5cfd572c21d4@nixpkgs.nixlore.dev>
In-Reply-To: <128557@nixpkgs.nixlore.dev>
References: <128557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128557/commits/5cfd572c21d47da019a8947ddb728596186ccab8
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before `runCommandNoCC` was used, which does not include

    preferLocalBuild = true;
    allowSubstitutes = false;

causing a bit of network traffic for each instantiation. Since the
files typically are trivial to build we may as well do them locally
and thereby avoid the network round trip.
---
 pkgs/pkgs-lib/formats.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 4d5395664612..d500bfc4029f 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -38,7 +38,7 @@ rec {
       };
     in valueType;
 
-    generate = name: value: pkgs.runCommandNoCC name {
+    generate = name: value: pkgs.runCommandLocal name {
       nativeBuildInputs = [ pkgs.jq ];
       value = builtins.toJSON value;
       passAsFile = [ "value" ];
@@ -121,7 +121,7 @@ rec {
       };
     in valueType;
 
-    generate = name: value: pkgs.runCommandNoCC name {
+    generate = name: value: pkgs.runCommandLocal name {
       nativeBuildInputs = [ pkgs.remarshal ];
       value = builtins.toJSON value;
       passAsFile = [ "value" ];
