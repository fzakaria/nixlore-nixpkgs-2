From: "Gustavo Araiza" <57430880+garaiza-93@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tokyo-night-gtk: init at 2023.01.17
Date: Mon, 13 Feb 2023 00:52:09 +0000
Message-ID: <216098.patch.0e36d95426fd@nixpkgs.nixlore.dev>
In-Reply-To: <216098@nixpkgs.nixlore.dev>
References: <216098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216098/commits/0e36d95426fd65efc5fff1e7ecbc79f2df355f11
X-GitHub-Login: garaiza-93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/tokyo-night-gtk/default.nix | 38 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/data/themes/tokyo-night-gtk/default.nix

diff --git a/pkgs/data/themes/tokyo-night-gtk/default.nix b/pkgs/data/themes/tokyo-night-gtk/default.nix
new file mode 100644
index 000000000000..a117562174e5
--- /dev/null
+++ b/pkgs/data/themes/tokyo-night-gtk/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, gtk-engine-murrine
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "tokyo-night-gtk";
+  version = "2023.01.17";
+
+  src = fetchFromGitHub {
+    owner = "Fausto-Korpsvart";
+    repo = "Tokyo-Night-GTK-Theme";
+    rev = "f7ae3421ac0d415ca57fb6224e093e12b8a980bb";
+    sha256 = "sha256-90V55pRfgiaP1huhD+3456ziJ2EU24iNQHt5Ro+g+M0=";
+  };
+
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/themes
+    cp -a themes/* $out/share/themes
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A GTK theme based on the Tokyo Night colour palette.";
+    homepage = "www.pling.com/p/1681315/";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ garaiza-93 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f20738844ad..4518d944709a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33295,6 +33295,8 @@ with pkgs;
 
   tofi = callPackage ../applications/misc/tofi { };
 
+  tokyo-night-gtk = callPackage ../data/themes/tokyo-night-gtk { };
+
   topydo = callPackage ../applications/misc/topydo {};
 
   torrential = callPackage ../applications/networking/p2p/torrential { };
