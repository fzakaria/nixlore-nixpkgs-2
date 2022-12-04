From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaiscr: init at unstable-2020-10-21
Date: Sun, 04 Dec 2022 00:25:10 +0000
Message-ID: <204375.patch.d6d9bac41724@nixpkgs.nixlore.dev>
In-Reply-To: <204375@nixpkgs.nixlore.dev>
References: <204375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204375/commits/d6d9bac41724b027ca62febbf3d2a1ecd819057c
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kaiscr/default.nix | 60 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/applications/video/kaiscr/default.nix

diff --git a/pkgs/applications/video/kaiscr/default.nix b/pkgs/applications/video/kaiscr/default.nix
new file mode 100644
index 000000000000..0a4fc4875e58
--- /dev/null
+++ b/pkgs/applications/video/kaiscr/default.nix
@@ -0,0 +1,60 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitea
+, gobject-introspection
+, gtk3
+, python3
+, pygobject3
+, wrapGAppsHook
+}:
+
+buildPythonApplication rec {
+  pname = "KaiScr";
+  version = "unstable-2020-10-21";
+
+  src = fetchFromGitea {
+    domain = "notabug.org";
+    owner = "farooqkz";
+    repo = pname;
+    rev = "3ebb16d29075d09fe0bb69f5a00d57e107cae6c2";
+    sha256 = "sha256-JnDjExGCfDKCvgH+h5QwYaTzaQ+2YEAkiSFrlw9PGOc=";
+  };
+
+  # src is plain Python3 scripts.
+  format = "other";
+  dontUseSetuptoolsBuild = true;
+  dontUsePipInstall = true;
+  dontUseSetuptoolsCheck = true;
+
+  postPatch = ''
+    # kailive is missing a shebang
+    sed -ie '1i/#!/usr/bin/env python3' kailive.py
+  '';
+
+  nativeBuildInputs = [ wrapGAppsHook gobject-introspection ];
+  buildInputs = [ gtk3 ];
+  propagatedBuildInputs = [ pygobject3 ];
+
+  installPhase = ''
+    install -Dm755 kailive.py $out/bin/kailive
+    install -Dm755 kaiscr.py $out/bin/kaiscr
+
+    # kaiscr can be ran manually, but kailive also imports it:
+    install -Dm555 kaiscr.py $out/lib/${python3.libPrefix}/site-packages/kaiscr.py
+    export PYTHONPATH=$PYTHONPATH:$(toPythonPath "$out")
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    $out/bin/kaiscr -h
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "Stream video and screenshot your KaiOS/FFOS device";
+    homepage = "https://notabug.org/farooqkz/KaiScr";
+    license = licenses.isc;
+    maintainers = with maintainers; [ ckie ];
+    mainProgram = "kaiscr";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f30247a59c4..672a27f79648 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8460,6 +8460,8 @@ with pkgs;
 
   kargo = callPackage ../tools/misc/kargo { };
 
+  kaiscr = python3Packages.callPackage ../applications/video/kaiscr { };
+
   kazam = callPackage ../applications/video/kazam { };
 
   kalibrate-rtl = callPackage ../applications/radio/kalibrate-rtl { };
