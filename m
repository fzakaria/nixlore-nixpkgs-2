From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] guake: remove gbr, setuptools deps
Date: Sun, 09 Oct 2022 09:45:58 +0000
Message-ID: <195210.patch.1441c7930e6b@nixpkgs.nixlore.dev>
In-Reply-To: <195210@nixpkgs.nixlore.dev>
References: <195210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195210/commits/1441c7930e6bda56bb6e3337010551a3437332a6
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/guake/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/guake/default.nix b/pkgs/applications/terminal-emulators/guake/default.nix
index 84674881a73a..ee28a2504781 100644
--- a/pkgs/applications/terminal-emulators/guake/default.nix
+++ b/pkgs/applications/terminal-emulators/guake/default.nix
@@ -51,15 +51,12 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [
     dbus-python
-    pbr
     pycairo
     pygobject3
-    setuptools
     setuptools-scm
     pyyaml
   ];
 
-  PBR_VERSION = version; # pbr needs either .git directory, sdist, or env var
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
   makeFlags = [
