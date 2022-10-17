From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.showdown: init at 2.1.0
Date: Mon, 17 Oct 2022 19:10:09 +0000
Message-ID: <196453.patch.183907097fdd@nixpkgs.nixlore.dev>
In-Reply-To: <196453@nixpkgs.nixlore.dev>
References: <196453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196453/commits/183907097fdd23bc70246467203df8c0f8283d2b
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |  1 +
 .../node-packages/node-packages.nix           | 21 +++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index f9bb0b1a82f1..844e457a7a9c 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -296,6 +296,7 @@
 , "socket.io"
 , "speed-test"
 , "sql-formatter"
+, "showdown"
 , "ssb-server"
 , "stackdriver-statsd-backend"
 , "stf"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index bcd84a04bb26..4742aa884a14 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -138558,6 +138558,27 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  showdown = nodeEnv.buildNodePackage {
+    name = "showdown";
+    packageName = "showdown";
+    version = "2.1.0";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/showdown/-/showdown-2.1.0.tgz";
+      sha512 = "/6NVYu4U819R2pUIk79n67SYgJHWCce0a5xTP979WbNp0FL9MN1I1QK662IDU1b6JzKTvmhgI7T7JYIxBi3kMQ==";
+    };
+    dependencies = [
+      sources."commander-9.4.1"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "A Markdown to HTML converter written in Javascript";
+      homepage = "http://showdownjs.com/";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   ssb-server = nodeEnv.buildNodePackage {
     name = "ssb-server";
     packageName = "ssb-server";
