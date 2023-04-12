From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] webkit2-sharp: Workaround build failure with WebKitGTK 2.40.0
Date: Wed, 12 Apr 2023 12:52:27 +0000
Message-ID: <225892.patch.029a32f463f9@nixpkgs.nixlore.dev>
In-Reply-To: <225892@nixpkgs.nixlore.dev>
References: <225892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225892/commits/029a32f463f95b89b59ae6e259cb8e4c9d24e8ee
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/webkit2-sharp/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/webkit2-sharp/default.nix b/pkgs/development/libraries/webkit2-sharp/default.nix
index b8a476b3b332..de10fff43da0 100644
--- a/pkgs/development/libraries/webkit2-sharp/default.nix
+++ b/pkgs/development/libraries/webkit2-sharp/default.nix
@@ -33,6 +33,14 @@ stdenv.mkDerivation rec {
     webkitgtk
   ];
 
+  postPatch = ''
+    # Workaround build failure with WebKitGTK 2.40.0
+    # https://github.com/hbons/webkit2-sharp/issues/6
+    substituteInPlace sources/webkit2-sharp-api.raw --replace \
+      '<field cname="parentInstance" access="public" writeable="false" readable="true" name="ParentInstance" type="GtkContainer*"/>' \
+      '<field cname="parent" access="public" writeable="false" readable="true" name="Parent" type="GtkContainer*"/>'
+  '';
+
   ac_cv_path_MONODOCER = "no";
   installFlagsArray = ["GAPIXMLDIR=/tmp/gapixml"];
 
