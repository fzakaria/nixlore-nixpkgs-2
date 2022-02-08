From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rcshist: init at 1.04
Date: Tue, 08 Feb 2022 01:38:49 +0000
Message-ID: <158533.patch.648461a9f2bd@nixpkgs.nixlore.dev>
In-Reply-To: <158533@nixpkgs.nixlore.dev>
References: <158533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158533/commits/648461a9f2bd73fb916ce1915c646d73464f9ba5
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/rcshist/default.nix    | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/version-management/rcshist/default.nix

diff --git a/pkgs/applications/version-management/rcshist/default.nix b/pkgs/applications/version-management/rcshist/default.nix
new file mode 100644
index 000000000000..60e6152f7215
--- /dev/null
+++ b/pkgs/applications/version-management/rcshist/default.nix
@@ -0,0 +1,22 @@
+{ lib
+, stdenv
+, fetchurl
+}:
+stdenv.mkDerivation
+  {
+    pname = "rcshist";
+    version = "1.04";
+    src =
+      fetchurl
+        {
+          url = "https://invisible-island.net/datafiles/release/rcshist.tar.gz";
+          sha256 = "01ab3xwgm934lxr8bm758am3vxwx4hxx7cc9prbgqj5nh30vdg1n";
+        };
+    meta = {
+      description = "Utitity to display complete revision history of a set of RCS files";
+      homepage = "https://invisible-island.net/rcshist/rcshist.html";
+      license = lib.licenses.bsd2;
+      maintainers = [ lib.maintainers.kaction ];
+      platforms = lib.platforms.unix;
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26f577a432c4..ffff96394597 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28633,6 +28633,8 @@ with pkgs;
 
   rcs = callPackage ../applications/version-management/rcs { };
 
+  rcshist = callPackage ../applications/version-management/rcshist { };
+
   rdesktop = callPackage ../applications/networking/remote/rdesktop { };
 
   rdedup = callPackage ../tools/backup/rdedup {
