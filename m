From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <anders@sorby.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] itch: init at version v1.24.0
Date: Tue, 19 Jan 2021 20:26:39 +0000
Message-ID: <110012.patch.51447ccd9985@nixpkgs.nixlore.dev>
In-Reply-To: <110012@nixpkgs.nixlore.dev>
References: <110012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110012/commits/51447ccd9985161232594575b45c4a715d7d196c
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add setup for itch.io desktop client. From issue #90233
---
 pkgs/games/itch/default.nix     | 55 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/games/itch/default.nix

diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
new file mode 100644
index 000000000000..f49bd9684a6e
--- /dev/null
+++ b/pkgs/games/itch/default.nix
@@ -0,0 +1,55 @@
+{ stdenv
+, fetchurl
+, go
+, nodejs
+, pkg-config
+, makeWrapper
+, makeDesktopItem
+, glib
+}:
+
+stdenv.mkDerivation rec {
+
+  version = "v1.24.0";
+  name = "itch-setup-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/itchio/itch-setup/archive/${version}.tar.gz";
+    sha256 = "1fwjg5wiyf0rjnwcxabyk05q1k8k6hj53vh1q2xz49y4fwq9sv1i";
+  };
+
+  buildInputs = [
+    makeWrapper nodejs go glib
+  ];
+
+  executableName = "$out/bin/itch";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    npm install
+    go run main.go
+  '';
+
+  # The desktop item properties should be kept in sync with data from upstream:
+  # https://github.com/vector-im/element-desktop/blob/develop/package.json
+  # desktopItem = makeDesktopItem {
+  #   name = "itch-desktop";
+  #   exec = "${executableName} %u";
+  #   icon = "element";
+  #   desktopName = "Itch";
+  #   genericName = "Itch.io desktop";
+  #   comment = meta.description;
+  #   categories = "Games;Game-client";
+  #   extraEntries = ''
+  #     StartupWMClass=element
+  #   '';
+  # };
+
+  meta = with stdenv.lib; {
+    homepage = "https://itch.io";
+    description =
+      "A desktop application that you can download and run games from itch.io with.";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9372b74e3dc..48c5da8d4d68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26459,6 +26459,8 @@ in
   # used as base package for iortcw forks
   iortcw_sp = callPackage ../games/iortcw/sp.nix { };
 
+  itch = callPackage ../games/itch/default.nix {  };
+
   ivan = callPackage ../games/ivan { };
 
   ja2-stracciatella = callPackage ../games/ja2-stracciatella { };
