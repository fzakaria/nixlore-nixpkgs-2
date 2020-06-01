From: "Nicolas Berbiche" <nicolas@normie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvmenu: init at unstable-2018-10-23
Date: Mon, 01 Jun 2020 14:06:47 +0000
Message-ID: <89309.patch.c8ae0edae447@nixpkgs.nixlore.dev>
In-Reply-To: <89309@nixpkgs.nixlore.dev>
References: <89309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89309/commits/c8ae0edae44703507c9e0ea81817d0996adf616a
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 10 +++++
 pkgs/applications/misc/mpvmenu/default.nix | 50 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/applications/misc/mpvmenu/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7163f1a9f2c2..d1d8cecbe1ee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8827,4 +8827,14 @@
     github = "cpcloud";
     githubId = 417981;
   };
+  berbiche = {
+    name = "Nicolas Berbiche";
+    email = "nicolas@normie.dev";
+    github = "berbiche";
+    githubId = 20448408;
+    keys = [{
+      longkeyid = "rsa4096/0xB461292445C6E696";
+      fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696";
+    }];
+  };
 }
diff --git a/pkgs/applications/misc/mpvmenu/default.nix b/pkgs/applications/misc/mpvmenu/default.nix
new file mode 100644
index 000000000000..003b20b229c5
--- /dev/null
+++ b/pkgs/applications/misc/mpvmenu/default.nix
@@ -0,0 +1,50 @@
+{ stdenv, fetchFromGitHub
+, gtk3, gobject-introspection, python3, wrapGAppsHook
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "mpvmenu";
+  version = "unstable-2018-10-23";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "nezumisama";
+    repo = "mpvmenu";
+    rev = "a1bc2e803c3b00a614282dde48d1c38547578eb2";
+    sha256 = "0sk5xsdzz30nn8mzx6mc2krm960sjw3gdl48dr0jmglxfp0snz09";
+  };
+
+  nativeBuildInputs = [ wrapGAppsHook ];
+
+  buildInputs = [ gobject-introspection gtk3 ];
+
+  propagatedBuildInputs = with python3.pkgs; [ pygobject3 ];
+
+  # To use wrapGAppsHook
+  strictDeps = false;
+
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/bin
+    cp mpvmenu $out/bin
+  '';
+  passthru.scriptName = "mpvmenu";
+
+  # Avoid double-wrapping
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Pop-up menu for mpv on X11";
+    homepage = "https://github.com/nezumisama/mpvmenu";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.berbiche ];
+    platforms = platforms.linux;
+    longDescription = ''
+      Requires the `input-ipc-server` option of mpv to be enabled
+      and set to `/run/user/$UID/mpv.sock` where `$UID` is your
+      user id (the result of `id -u` or `$UID`).
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 039c1f78af9f..7970d1d06aef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26737,4 +26737,6 @@ in
   vpsfree-client = callPackage ../tools/virtualization/vpsfree-client {};
 
   gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
+
+  mpvmenu = callPackage ../applications/misc/mpvmenu {};
 }
