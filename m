From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] New Aleph One scenario alephone-yuge
Date: Mon, 22 May 2023 17:10:14 +0000
Message-ID: <233459.patch.cc70f9fd6668@nixpkgs.nixlore.dev>
In-Reply-To: <233459@nixpkgs.nixlore.dev>
References: <233459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233459/commits/cc70f9fd66687754fbce8f237141dc9631218516
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/alephone/yuge/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/games/alephone/yuge/default.nix

diff --git a/pkgs/games/alephone/yuge/default.nix b/pkgs/games/alephone/yuge/default.nix
new file mode 100644
index 000000000000..6ae73f984a4f
--- /dev/null
+++ b/pkgs/games/alephone/yuge/default.nix
@@ -0,0 +1,18 @@
+{ alephone, fetchurl }:
+
+alephone.makeWrapper rec {
+  pname = "yuge";
+  version = "0";
+  desktopName = "Marathon-Yuge";
+
+  zip = fetchurl {
+    url = "https://lochnits.com/marathon/yuge/files/Mararthon_Yuge.zip";
+    sha256 = "sha256-dZHInYThB/4igpAXbUadXwPvh2Fl3XGZ4ficg7IEnNc=";
+  };
+
+  meta = {
+    description =
+      "30 level Marathon scenario, plus 225 secret levels for many extra hours of gameplay";
+    homepage = "https://lochnits.com/marathon/yuge/";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df6c2fcf9ca6..c4a664ae8687 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36096,6 +36096,8 @@ with pkgs;
   alephone-rubicon-x = callPackage ../games/alephone/rubicon-x { };
   alephone-pathways-into-darkness =
     callPackage ../games/alephone/pathways-into-darkness { };
+  alephone-yuge =
+    callPackage ../games/alephone/yuge { };
 
   alienarena = callPackage ../games/alienarena { };
 
