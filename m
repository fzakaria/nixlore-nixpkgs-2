From: "Dominik Ritter" <dritter03@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] josm: Extract hashes and version into separate json file
Date: Sun, 30 Jul 2023 22:29:14 +0000
Message-ID: <246258.patch.be12b2eaf168@nixpkgs.nixlore.dev>
In-Reply-To: <246258@nixpkgs.nixlore.dev>
References: <246258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246258/commits/be12b2eaf16836461846c3809e981e542a12aea7
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/josm/default.nix   | 13 +++++++------
 pkgs/applications/misc/josm/versions.json |  9 +++++++++
 2 files changed, 16 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/misc/josm/versions.json

diff --git a/pkgs/applications/misc/josm/default.nix b/pkgs/applications/misc/josm/default.nix
index 3a920d191587..1882d6411c63 100644
--- a/pkgs/applications/misc/josm/default.nix
+++ b/pkgs/applications/misc/josm/default.nix
@@ -3,19 +3,20 @@
 }:
 let
   pname = "josm";
-  version = "18789";
+  versions = builtins.fromJSON (lib.readFile (./versions.json));
+  version = versions.version;
   srcs = {
     jar = fetchurl {
-      url = "https://josm.openstreetmap.de/download/josm-snapshot-${version}.jar";
-      hash = "sha256-0NuCdGqDNY+UCXv9AhX4oT0WJbxMc5ghkL0YvqVWXOs=";
+      url = "https://josm.openstreetmap.de/download/josm-snapshot-${versions.version}.jar";
+      hash = versions.linux.hash;
     };
     macosx = fetchurl {
-      url = "https://josm.openstreetmap.de/download/macosx/josm-macos-${version}-java17.zip";
-      hash = "sha256-f8VoPMF7cR6idzadkXC6/oUfzq4dnKb3UPa2JjsRNsw=";
+      url = "https://josm.openstreetmap.de/download/macosx/josm-macos-${versions.version}-java17.zip";
+      hash = versions.macosx.hash;
     };
     pkg = fetchsvn {
       url = "https://josm.openstreetmap.de/svn/trunk/native/linux/tested";
-      rev = version;
+      rev = versions.version;
       sha256 = "sha256-/zdOaiyuvSwdVZcnw0ghDj2I+YKpFLc12fjZUMtRtVg=";
     };
   };
diff --git a/pkgs/applications/misc/josm/versions.json b/pkgs/applications/misc/josm/versions.json
new file mode 100644
index 000000000000..ab367e482336
--- /dev/null
+++ b/pkgs/applications/misc/josm/versions.json
@@ -0,0 +1,9 @@
+{
+  "version": "18789",
+  "linux": {
+    "hash": "sha256-0NuCdGqDNY+UCXv9AhX4oT0WJbxMc5ghkL0YvqVWXOs="
+  },
+  "macosx": {
+    "hash": "sha256-f8VoPMF7cR6idzadkXC6/oUfzq4dnKb3UPa2JjsRNsw="
+  }
+}
