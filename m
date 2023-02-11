From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] baserow: expose `python` and `pythonPath` for module consumers
Date: Sat, 11 Feb 2023 19:25:48 +0000
Message-ID: <215865.patch.64c914a99f14@nixpkgs.nixlore.dev>
In-Reply-To: <215865@nixpkgs.nixlore.dev>
References: <215865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215865/commits/64c914a99f1423e5b768ac5d07153c71ba90a28a
X-GitHub-Login: JulienMalka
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
