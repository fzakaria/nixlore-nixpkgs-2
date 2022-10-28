From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: remove setuptools_rust from runtime dependencies
Date: Fri, 28 Oct 2022 06:28:21 +0000
Message-ID: <198215.patch.031aabe5f87d@nixpkgs.nixlore.dev>
In-Reply-To: <198215@nixpkgs.nixlore.dev>
References: <198215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198215/commits/031aabe5f87de593a144c806c5cd79a5c5ab902a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7a59fe459e4f1dfccfd300ed503a7d6baaf5d01)
---
 pkgs/servers/matrix-synapse/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 140ee000b6d7..e96c3f18aa77 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -27,6 +27,12 @@ buildPythonApplication rec {
     hash = "sha256-RJq4mdPtnAR45rAycGDSSuvZwkJPOiqFBp+8mnBTKvU=";
   };
 
+  postPatch = ''
+    # Remove setuptools_rust from runtime dependencies
+    # https://github.com/matrix-org/synapse/blob/v1.69.0/pyproject.toml#L177-L185
+    sed -i '/^setuptools_rust =/d' pyproject.toml
+  '';
+
   nativeBuildInputs = [
     poetry-core
     rustPlatform.cargoSetupHook
