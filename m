From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] display-managers/set-session: add typing hints + mypy
Date: Tue, 30 May 2023 07:47:20 +0000
Message-ID: <234955.patch.b6c473a4ca02@nixpkgs.nixlore.dev>
In-Reply-To: <234955@nixpkgs.nixlore.dev>
References: <234955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234955/commits/b6c473a4ca025edd786c6942d08badac4efbead5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/display-managers/account-service-util.nix   | 13 ++++++++++---
 .../services/x11/display-managers/set-session.py    |  8 ++++----
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/account-service-util.nix b/nixos/modules/services/x11/display-managers/account-service-util.nix
index 861976d1186f..5d054ef31714 100644
--- a/nixos/modules/services/x11/display-managers/account-service-util.nix
+++ b/nixos/modules/services/x11/display-managers/account-service-util.nix
@@ -4,6 +4,7 @@
 , python3
 , wrapGAppsHook
 , lib
+, mypy
 }:
 
 python3.pkgs.buildPythonApplication {
@@ -32,10 +33,16 @@ python3.pkgs.buildPythonApplication {
     ordered-set
   ];
 
+  checkInputs = [
+    mypy
+  ];
+
   installPhase = ''
-    mkdir -p $out/bin
-    cp $src $out/bin/set-session
-    chmod +x $out/bin/set-session
+    install -m755 -D $src $out/bin/set-session
+  '';
+
+  checkPhase = ''
+    mypy --ignore-missing-imports $src
   '';
 
   meta = with lib; {
diff --git a/nixos/modules/services/x11/display-managers/set-session.py b/nixos/modules/services/x11/display-managers/set-session.py
index 75940efe32b4..9168bbec5b3a 100755
--- a/nixos/modules/services/x11/display-managers/set-session.py
+++ b/nixos/modules/services/x11/display-managers/set-session.py
@@ -7,7 +7,7 @@ from gi.repository import AccountsService, GLib
 from ordered_set import OrderedSet
 
 
-def get_session_file(session):
+def get_session_file(session: str) -> str:
     system_data_dirs = GLib.get_system_data_dirs()
 
     session_dirs = OrderedSet(
@@ -41,15 +41,15 @@ def get_session_file(session):
         return session_files[0]
 
 
-def is_session_xsession(session_file):
+def is_session_xsession(session_file: str) -> bool:
     return "/xsessions/" in session_file
 
 
-def is_session_wayland(session_file):
+def is_session_wayland(session_file: str) -> bool:
     return "/wayland-sessions/" in session_file
 
 
-def main():
+def main() -> None:
     parser = argparse.ArgumentParser(
         description="Set session type for all normal users."
     )
