From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterlab_server: create temp home for tests
Date: Sat, 16 Jul 2022 22:14:42 +0000
Message-ID: <181769.patch.e281f1543920@nixpkgs.nixlore.dev>
In-Reply-To: <181769@nixpkgs.nixlore.dev>
References: <181769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181769/commits/e281f15439202cf1575191d9220768a1912f7c53
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd414d016b2711f36627823f76cbef7e6ffccf85)
---
 pkgs/development/python-modules/jupyterlab_server/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/jupyterlab_server/default.nix b/pkgs/development/python-modules/jupyterlab_server/default.nix
index 1ed563ed08f8..fffaeca691d6 100644
--- a/pkgs/development/python-modules/jupyterlab_server/default.nix
+++ b/pkgs/development/python-modules/jupyterlab_server/default.nix
@@ -42,6 +42,10 @@ buildPythonPackage rec {
     ruamel-yaml
   ];
 
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
