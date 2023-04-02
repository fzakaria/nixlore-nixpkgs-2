From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] emptty: add wrapper
Date: Sun, 02 Apr 2023 15:56:54 +0000
Message-ID: <224378.patch.fa772e5f36ed@nixpkgs.nixlore.dev>
In-Reply-To: <224378@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378/commits/fa772e5f36ed0734a0af7a3eb7bfa2753cd34848
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/emptty/default.nix       |  2 +-
 .../display-managers/emptty/wrapper.nix       | 41 +++++++++++++++++++
 2 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/display-managers/emptty/wrapper.nix

diff --git a/pkgs/applications/display-managers/emptty/default.nix b/pkgs/applications/display-managers/emptty/default.nix
index 70d71637ff5d..71b9977bf6a6 100644
--- a/pkgs/applications/display-managers/emptty/default.nix
+++ b/pkgs/applications/display-managers/emptty/default.nix
@@ -11,7 +11,7 @@
 ,
 }:
 buildGoModule rec {
-  pname = "emptty";
+  pname = "emptty-unwrapped";
   version = "0.9.1";
 
   src = fetchFromGitHub {
diff --git a/pkgs/applications/display-managers/emptty/wrapper.nix b/pkgs/applications/display-managers/emptty/wrapper.nix
new file mode 100644
index 000000000000..df88a99aec2f
--- /dev/null
+++ b/pkgs/applications/display-managers/emptty/wrapper.nix
@@ -0,0 +1,41 @@
+{ stdenvNoCC
+, makeWrapper
+, emptty-unwrapped
+, additionalPathEntries ? [ ]
+, util-linuxMinimal
+, getent
+, dbus
+, xorg
+, lib
+, systemPath ? null
+, ...
+}:
+let
+  runtimePath = lib.makeBinPath ([
+    getent
+    util-linuxMinimal
+    dbus
+    xorg.xauth
+  ]
+  ++ (lib.lists.optionals (systemPath != null) [ systemPath ])
+  ++ additionalPathEntries);
+in
+stdenvNoCC.mkDerivation {
+  pname = "emptty";
+
+  inherit (emptty-unwrapped) version;
+  src = emptty-unwrapped;
+
+  buildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -r $src/* $out
+  '';
+
+  postFixup = ''
+    wrapProgram \
+        $out/bin/emptty \
+        --prefix PATH ":" ${runtimePath}
+  '';
+}
