From: "Dawid Sowa" <dawid_sowa@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.recents: init at 2019-11-29
Date: Sun, 11 Oct 2020 21:27:07 +0000
Message-ID: <100278.patch.45345e149eb8@nixpkgs.nixlore.dev>
In-Reply-To: <100278@nixpkgs.nixlore.dev>
References: <100278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100278/commits/45345e149eb8cbdf6b804640c3717657ec3f047e
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome-3/extensions/recents/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/desktops/gnome-3/extensions/recents/default.nix

diff --git a/pkgs/desktops/gnome-3/extensions/recents/default.nix b/pkgs/desktops/gnome-3/extensions/recents/default.nix
new file mode 100644
index 000000000000..ad7896eb72cc
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/recents/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, gnome3 }:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-shell-extension-recents";
+  version = "2019-11-29";
+
+  src = fetchFromGitHub {
+    repo = "gnome-shell-extension-Recents";
+    owner = "leonardo-bartoli";
+    rev = "c9b9355ba20f45a3449dcca514957665ad9ae442";
+    sha256 = "0dlw67vllxamxgijciw021x7vls23jgriiyhyv38j4x99w6ba3xb";
+  };
+
+  uuid = "Recents@leonardo.bartoli.gmail.com";
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/gnome-shell/extensions
+    cp -r ./ $out/share/gnome-shell/extensions/${uuid}
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Adds an indicator to gnome shell panel to quickly navigate recent open files";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ dawidsowa ];
+    homepage = "https://github.com/leonardo-bartoli/gnome-shell-extension-Recents";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 567d4d08d21b..5393dfaabafd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25732,6 +25732,7 @@ in
     no-title-bar = callPackage ../desktops/gnome-3/extensions/no-title-bar { };
     paperwm = callPackage ../desktops/gnome-3/extensions/paperwm { };
     pidgin-im-integration = callPackage ../desktops/gnome-3/extensions/pidgin-im-integration { };
+    recents = callPackage ../desktops/gnome-3/extensions/recents { };
     remove-dropdown-arrows = callPackage ../desktops/gnome-3/extensions/remove-dropdown-arrows { };
     sound-output-device-chooser = callPackage ../desktops/gnome-3/extensions/sound-output-device-chooser { };
     system-monitor = callPackage ../desktops/gnome-3/extensions/system-monitor { };
