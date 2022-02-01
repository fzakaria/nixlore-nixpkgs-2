From: "selene57" <selene57.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] levuaska-gtk-theme: init at 1.0
Date: Tue, 01 Feb 2022 07:23:56 +0000
Message-ID: <157654.patch.f2c677b026ab@nixpkgs.nixlore.dev>
In-Reply-To: <157654@nixpkgs.nixlore.dev>
References: <157654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157654/commits/f2c677b026ab00cd42298813599d105cdde7a4c6
X-GitHub-Login: selene57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/levuaska-gtk-theme/default.nix     | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/data/themes/levuaska-gtk-theme/default.nix

diff --git a/pkgs/data/themes/levuaska-gtk-theme/default.nix b/pkgs/data/themes/levuaska-gtk-theme/default.nix
new file mode 100644
index 000000000000..741571c2e166
--- /dev/null
+++ b/pkgs/data/themes/levuaska-gtk-theme/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenvNoCC, fetchFromGitHub, autoreconfHook, gtk_engines }:
+
+stdenvNoCC.mkDerivation rec {
+  version = "unstable-2021-01-31";
+  pname = "levuaska-gtk-theme";
+
+  src = fetchFromGitHub {
+    owner = "selene57";
+    repo = pname;
+    rev = "eaf668545d2450a7cc1b9f8a1fbfcd50df8fa5d8";
+    sha256 = "M43YyquFwwzxdhS9D+4nkaebHs1SDAz8cA+LcuU72LI=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [ gtk_engines ];
+
+  postPatch = ''
+    substituteInPlace Makefile.am --replace '$(DESTDIR)'/usr $out
+  '';
+
+  preferLocalBuild = true;
+
+  meta = with lib; {
+    description = "A flat material dark gtk theme by saimoomedits inspired by owl4ce's fleon theme";
+    homepage = "https://github.com/saimoomedits/levuaska";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.selene57 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ff251c87307..ec1bb5ccb97c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23830,6 +23830,8 @@ with pkgs;
 
   ledger-udev-rules = callPackage ../os-specific/linux/ledger-udev-rules {};
 
+  levuaska-gtk-theme = callPackage ../data/themes/levuaska-gtk-theme {  };
+
   inherit (callPackages ../data/fonts/liberation-fonts { })
     liberation_ttf_v1
     liberation_ttf_v2
