From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterlab_server: create temp home for tests
Date: Wed, 29 Jun 2022 12:10:32 +0000
Message-ID: <179564.patch.cd414d016b27@nixpkgs.nixlore.dev>
In-Reply-To: <179564@nixpkgs.nixlore.dev>
References: <179564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179564/commits/cd414d016b2711f36627823f76cbef7e6ffccf85
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
