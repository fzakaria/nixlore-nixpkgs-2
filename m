From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] baserow: expose `python` and `pythonPath` for module consumers
Date: Fri, 09 Jun 2023 16:32:44 +0000
Message-ID: <236877.patch.66095a52b4e8@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/66095a52b4e8eec6bd0d7efdca2b70aa66408a11
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/baserow/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/baserow/default.nix b/pkgs/servers/baserow/default.nix
index feefa7e32e16..2f8fd4ae8ee4 100644
--- a/pkgs/servers/baserow/default.nix
+++ b/pkgs/servers/baserow/default.nix
@@ -149,6 +149,12 @@ with python.pkgs; buildPythonApplication rec {
 
   DJANGO_SETTINGS_MODULE = "baserow.config.settings.test";
 
+  passthru = {
+    # PYTHONPATH of all dependencies used by the package
+    inherit python;
+    pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
+
+  };
   meta = with lib; {
     description = "No-code database and Airtable alternative";
     homepage = "https://baserow.io";
