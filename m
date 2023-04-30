From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-synapse.tools.synadm: Add update script
Date: Sun, 30 Apr 2023 20:58:51 +0000
Message-ID: <229179.patch.1d0be9841b24@nixpkgs.nixlore.dev>
In-Reply-To: <229179@nixpkgs.nixlore.dev>
References: <229179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229179/commits/1d0be9841b24da56066daa6f07523103758661bd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The r-ryantm bot tries to update the package, but fails to do so, unless
we provide an update script.

Co-Authored-By: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 pkgs/servers/matrix-synapse/tools/synadm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/matrix-synapse/tools/synadm.nix b/pkgs/servers/matrix-synapse/tools/synadm.nix
index 77117a674ce2..91efac65b604 100644
--- a/pkgs/servers/matrix-synapse/tools/synadm.nix
+++ b/pkgs/servers/matrix-synapse/tools/synadm.nix
@@ -1,4 +1,5 @@
 { lib
+, nix-update-script
 , python3
 }:
 
@@ -28,6 +29,8 @@ python3.pkgs.buildPythonApplication rec {
     runHook postCheck
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Command line admin tool for Synapse";
     longDescription = ''
