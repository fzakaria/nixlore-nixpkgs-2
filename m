From: "Carlos Lobo" <86011416+CarlosLoboxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xnotify: init at unstable-2021-12-22
Date: Thu, 23 Dec 2021 15:34:32 +0000
Message-ID: <151892.patch.0bc3c2bf4928@nixpkgs.nixlore.dev>
In-Reply-To: <151892@nixpkgs.nixlore.dev>
References: <151892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151892/commits/0bc3c2bf49287ceb226d323efb923c4c5c44228f
X-GitHub-Login: CarlosLoboxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xnotify/default.nix | 34 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/misc/xnotify/default.nix

diff --git a/pkgs/applications/misc/xnotify/default.nix b/pkgs/applications/misc/xnotify/default.nix
new file mode 100644
index 000000000000..50da6da8863f
--- /dev/null
+++ b/pkgs/applications/misc/xnotify/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, libX11, libXinerama, libXft, imlib2 }:
+
+stdenv.mkDerivation {
+  pname = "xnotify";
+  version = "unstable-2021-12-22";
+
+  src = fetchFromGitHub {
+    owner = "phillbush";
+    repo = "xnotify";
+    rev = "cacfb959effd61f932faf87c4e5bf37c9d2ef2ea";
+    sha256 = "1hvgfrcpzp7q6jn808f7jj824360mlfhym60w02ylh99p582hc3c";
+  };
+
+  buildInputs = [
+    libX11 libXinerama libXft imlib2
+  ];
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = with lib; {
+    description = "xnotify - popup a notification on the screen";
+    longDescription = ''
+      xnotify is a notification launcher for X, it receives a notification
+      specification from standard input and shows a notification on the screen.
+      The notification disappears automatically after a given number of seconds 
+      or after a mouse click is operated on it.
+    '';
+    homepage = "https://github.com/phillbush/xnotify";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ CarlosLoboxyz ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a72ee7ab0e3e..a8b57b55e254 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34064,4 +34064,6 @@ with pkgs;
   };
 
   zthrottle = callPackage ../tools/misc/zthrottle { };
+
+  xnotify = callPackage ../applications/misc/xnotify {};
 }
