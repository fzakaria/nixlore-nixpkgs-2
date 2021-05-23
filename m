From: "Noah D. Brenowitz" <nbren12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.jupyter_server: allow local networking
Date: Sun, 23 May 2021 04:42:17 +0000
Message-ID: <124101.patch.1244ddc7c66e@nixpkgs.nixlore.dev>
In-Reply-To: <124101@nixpkgs.nixlore.dev>
References: <124101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124101/commits/1244ddc7c66e0a87bd0f1c16ddf7c23c1d42d9f3
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter_server/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jupyter_server/default.nix b/pkgs/development/python-modules/jupyter_server/default.nix
index e444b2ea3c0d..f90c521b553b 100644
--- a/pkgs/development/python-modules/jupyter_server/default.nix
+++ b/pkgs/development/python-modules/jupyter_server/default.nix
@@ -77,6 +77,8 @@ buildPythonPackage rec {
     "test_delete"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "The backend—i.e. core services, APIs, and REST endpoints—to Jupyter web applications.";
     homepage = "https://github.com/jupyter-server/jupyter_server";
