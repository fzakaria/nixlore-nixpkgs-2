From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkcord3: init at 0.0.4
Date: Wed, 02 Sep 2020 01:15:42 +0000
Message-ID: <96941.patch.6ce2f748c69b@nixpkgs.nixlore.dev>
In-Reply-To: <96941@nixpkgs.nixlore.dev>
References: <96941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96941/commits/6ce2f748c69bcb46b62d7774ad3bf775c4c2526f
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/gtkcord3/default.nix   | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/gtkcord3/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/gtkcord3/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord3/default.nix
new file mode 100644
index 000000000000..030d566b97e7
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/gtkcord3/default.nix
@@ -0,0 +1,46 @@
+{ stdenv, buildGoModule, fetchFromGitHub
+, pkg-config, makeDesktopItem
+, gtk3, libhandy
+}:
+
+buildGoModule rec {
+  pname = "gtkcord3";
+  version = "0.0.4";
+
+  src = fetchFromGitHub {
+    owner = "diamondburned";
+    repo = pname;
+    rev = "v" + version;
+    sha256 = "sha256-zdku9lpoanV/wDq8H+0bw4yaVaeZxYT2RP1+UDQAJlk=";
+  };
+
+  vendorSha256 = "sha256-Ngq1RUc+w3GbslYJhb8U7OvlkRO6ANn8ICRLhkFH+E8=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gtk3 libhandy ];
+
+  subPackages = [ "." ];
+
+  postInstall = ''
+    cp -r ${
+      makeDesktopItem {
+        name = "gtkcord3";
+        exec = "@out@/bin/gtkcord3";
+        terminal = "true";
+        desktopName = "Gtkcord3";
+        genericName = "Discord client";
+        categories = "Network;Chat";
+        comment = meta.description;
+      }
+    }/* $out/
+    substituteAllInPlace $out/share/applications/*
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/diamondburned/gtkcord3";
+    description = "A Gtk3 Discord client in Golang";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ colemickens ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c840736728c6..a92953f6e79f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20393,6 +20393,8 @@ in
 
   gthumb = callPackage ../applications/graphics/gthumb { };
 
+  gtkcord3 = callPackage ../applications/networking/instant-messengers/gtkcord3 { };
+
   gtimelog = pythonPackages.gtimelog;
 
   inherit (gnome3) gucharmap;
