From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aws-sso-cli: add xdg-utils dependency
Date: Mon, 11 Jul 2022 11:50:53 +0000
Message-ID: <181089.patch.c308cc97348b@nixpkgs.nixlore.dev>
In-Reply-To: <181089@nixpkgs.nixlore.dev>
References: <181089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181089/commits/c308cc97348bbd875fa0f3967c81e1ffd1987e97
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the tool opens up the browser it requires xdg-open
---
 pkgs/tools/admin/aws-sso-cli/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/aws-sso-cli/default.nix b/pkgs/tools/admin/aws-sso-cli/default.nix
index 96ee8959dba8..f5f81092a879 100644
--- a/pkgs/tools/admin/aws-sso-cli/default.nix
+++ b/pkgs/tools/admin/aws-sso-cli/default.nix
@@ -1,4 +1,4 @@
-{ buildGoModule, fetchFromGitHub, lib }:
+{ buildGoModule, fetchFromGitHub, lib, makeWrapper, xdg-utils }:
   buildGoModule rec {
     pname = "aws-sso-cli";
     version = "1.9.2";
@@ -11,8 +11,12 @@
     };
     vendorSha256 = "BlSCLvlrKiubMtfFSZ5ppMmL2ZhJcBXxJfeRgMADYB4=";
 
+    nativeBuildInputs = [ makeWrapper ];
+
     postInstall = ''
       mv $out/bin/cmd $out/bin/aws-sso
+      wrapProgram $out/bin/aws-sso \
+        --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}
     '';
 
     meta = with lib; {
