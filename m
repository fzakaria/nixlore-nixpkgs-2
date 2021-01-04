From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/34] lomiri.indicator-network: init at unstable 2019-09-07
Date: Mon, 04 Jan 2021 02:49:39 +0000
Message-ID: <108366.patch.7107863522aa@nixpkgs.nixlore.dev>
In-Reply-To: <108366@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366/commits/7107863522aaebd21551328d2162ba731b33ed26
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |  1 +
 .../lomiri/indicator-network/default.nix      | 40 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/indicator-network/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 15f43d8a49f7..ccd11ee4625d 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -19,5 +19,6 @@ let
     url-dispatcher = callPackage ./url-dispatcher { };
     libqofono = callPackage ./libqofono { };
     gmenuharness = callPackage ./gmenuharness { };
+    indicator-network = callPackage ./indicator-network { };
   };
 in makeScope libsForQt5.newScope packages
diff --git a/pkgs/desktops/lomiri/indicator-network/default.nix b/pkgs/desktops/lomiri/indicator-network/default.nix
new file mode 100644
index 000000000000..d3b3d7fd6f23
--- /dev/null
+++ b/pkgs/desktops/lomiri/indicator-network/default.nix
@@ -0,0 +1,40 @@
+{ mkDerivation, lib, fetchFromGitHub
+, cmake, cmake-extras, intltool
+, qtbase, unity-api, ofono, networkmanager, libsecret, url-dispatcher, gsettings-qt, libqofono, libqtdbustest, libqtdbusmock, gmenuharness
+}:
+
+mkDerivation rec {
+  pname = "indicator-network-unstable";
+  version = "2019-09-07";
+
+  src = fetchFromGitHub {
+    owner = "ubports";
+    repo = "indicator-network";
+    rev = "2539978c51684822733fbbd7ebb6971d671492a0";
+    sha256 = "18dm2mwki5827b369mj1yrdpcmw1x97mhg8f94hgivjyvx793sa8";
+  };
+
+  postPatch = ''
+    substituteInPlace data/CMakeLists.txt \
+      --replace "/usr" "$out"
+  '';
+
+  nativeBuildInputs = [ cmake cmake-extras intltool ];
+
+  buildInputs = [ qtbase unity-api ofono networkmanager libsecret url-dispatcher gsettings-qt libqofono libqtdbustest libqtdbusmock gmenuharness ];
+
+  cmakeFlags = [ "-DGSETTINGS_LOCALINSTALL=ON" ];
+
+  meta = with lib; {
+    description = "Systems settings menu service - Network indicator";
+    longDescription = ''
+      The Indicator-network service is responsible for exporting the system settings
+      menu through dbus.
+      Includes the Ubuntu Connectivity API.
+    '';
+    homepage = "https://launchpad.net/indicator-network";
+    license = with licenses; [ gpl3Only lgpl3Only ];
+    maintainers = with maintainers; [ OPNA2608 ];
+    platforms = platforms.linux;
+  };
+}
