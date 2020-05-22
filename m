From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sway-contrib.inactive-windows-transparency: init
Date: Fri, 22 May 2020 05:42:58 +0000
Message-ID: <88577.patch.1db748ef6aa4@nixpkgs.nixlore.dev>
In-Reply-To: <88577@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577/commits/1db748ef6aa41ec9777a9bf97963d3a4f38866c0
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at sway-unwrapped.version
---
 .../window-managers/sway/contrib.nix          | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
index 6ab8ea4ec8ec..e2c27fb470f7 100644
--- a/pkgs/applications/window-managers/sway/contrib.nix
+++ b/pkgs/applications/window-managers/sway/contrib.nix
@@ -1,4 +1,5 @@
 { stdenv
+
 , fetchurl
 , coreutils
 , makeWrapper
@@ -9,6 +10,8 @@
 , slurp
 , grim
 , jq
+
+, python3Packages
 }:
 
 {
@@ -76,4 +79,29 @@ grimshot = stdenv.mkDerivation rec {
   };
 };
 
+
+inactive-windows-transparency = python3Packages.buildPythonApplication rec {
+  # long name is long
+  lname = "inactive-windows-transparency";
+  pname = "sway-${lname}";
+  version = sway-unwrapped.version;
+
+  src = sway-unwrapped.src;
+
+  format = "other";
+  dontBuild = true;
+  dontConfigure = true;
+
+  propagatedBuildInputs = [ python3Packages.i3ipc ];
+
+  installPhase = ''
+    install -Dm 0755 $src/contrib/${lname}.py $out/bin/${lname}.py
+  '';
+
+  meta = sway-unwrapped.meta // {
+    description = "It makes inactive sway windows transparent";
+    homepage    = "https://github.com/swaywm/sway/tree/${sway-unwrapped.version}/contrib";
+  };
+};
+
 }
