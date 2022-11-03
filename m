From: "quasigod-io" <quasigod-io@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-screenaudio: init at 1.8.0
Date: Thu, 03 Nov 2022 18:12:10 +0000
Message-ID: <199379.patch.343da95e520d@nixpkgs.nixlore.dev>
In-Reply-To: <199379@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379/commits/343da95e520dc1010ba4808c70824220b4ece59a
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix

Co-authored-by: huantian <davidtianli@gmail.com>

Update pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix

Co-authored-by: huantian <davidtianli@gmail.com>

Update pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix

Co-authored-by: huantian <davidtianli@gmail.com>

Update pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix

Co-authored-by: huantian <davidtianli@gmail.com>
---
 .../discord-screenaudio/default.nix           | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
new file mode 100644
index 000000000000..b0968e99b2dd
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/discord-screenaudio/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, wrapQtAppsHook
+, pkg-config
+, qtbase
+, qtwebengine
+, knotifications
+, kxmlgui
+, kglobalaccel
+, pipewire
+, xdg-desktop-portal
+}:
+
+stdenv.mkDerivation rec {
+  pname = "discord-screenaudio";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "maltejur";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-PPP/+7x0dcQHowB7hUZu85LK/G+ohrPeRB0vv6e3PBg=";
+    fetchSubmodules = true;
+  };
+
+  cmakeFlags = [
+    "-DPipeWire_INCLUDE_DIRS=${pipewire.dev}/include/pipewire-0.3"
+    "-DSpa_INCLUDE_DIRS=${pipewire.dev}/include/spa-0.2"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtbase
+    qtwebengine
+    knotifications
+    kxmlgui
+    kglobalaccel
+    pipewire
+    pipewire.pulse
+    xdg-desktop-portal
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/maltejur/discord-screenaudio";
+    description = "A custom discord client that supports streaming with audio on Linux";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ michaelBelsanti ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 73b601bbb8e9..9ba1c035ab59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39599,6 +39599,8 @@ with pkgs;
     branch = "canary";
   };
 
+  discord-screenaudio = libsForQt5.callPackage ../applications/networking/instant-messengers/discord-screenaudio { };
+
   golden-cheetah = libsForQt5.callPackage ../applications/misc/golden-cheetah { };
 
   golden-cheetah-bin = callPackage ../applications/misc/golden-cheetah-bin {};
