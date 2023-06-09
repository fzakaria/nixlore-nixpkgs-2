From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/24] baserow: test the import of `baserow` module
Date: Fri, 09 Jun 2023 16:32:43 +0000
Message-ID: <236877.patch.d8127b7f395c@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/d8127b7f395c47bbdc891154e6e3ab350c6e51ca
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a WSGI application, thus, it is not stupid to try to import it.
---
 pkgs/servers/baserow/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
index 3202da537244..feefa7e32e16 100644
--- a/pkgs/servers/baserow/default.nix
+++ b/pkgs/servers/baserow/default.nix
@@ -145,6 +145,8 @@ with python.pkgs; buildPythonApplication rec {
     "tests/baserow/ws"
   ];
 
+  pythonImportsCheck = [ "baserow" ];
+
   DJANGO_SETTINGS_MODULE = "baserow.config.settings.test";
 
   meta = with lib; {
