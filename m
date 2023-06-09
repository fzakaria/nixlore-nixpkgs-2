From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-sh: mark vulnerable due to RCE
Date: Fri, 09 Jun 2023 10:13:56 +0000
Message-ID: <236820.patch.4603299d0dc2@nixpkgs.nixlore.dev>
In-Reply-To: <236820@nixpkgs.nixlore.dev>
References: <236820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236820/commits/4603299d0dc2f79534f01434eb7f84c62294bd19
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be made to execute arbitrary remote code, through challenge token
abuse.
---
 pkgs/tools/admin/acme-sh/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/admin/acme-sh/default.nix b/pkgs/tools/admin/acme-sh/default.nix
index d6c661583e6e..29f2075ee1ff 100644
--- a/pkgs/tools/admin/acme-sh/default.nix
+++ b/pkgs/tools/admin/acme-sh/default.nix
@@ -74,5 +74,8 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     maintainers = with lib.maintainers; [ mkaito ] ++ teams.serokell.members;
     inherit (coreutils.meta) platforms;
+    knownVulnerabilities = [
+      "Arbitrary remote code execution; https://github.com/acmesh-official/acme.sh/issues/4659"
+    ];
   };
 }
