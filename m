From: "Stephane Schitter" <stephane@frozenkiwi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcubePlugins.contextmenu: init at 3.3.1
Date: Sun, 07 Aug 2022 20:10:20 +0000
Message-ID: <185589.patch.6eaabd29a3c8@nixpkgs.nixlore.dev>
In-Reply-To: <185589@nixpkgs.nixlore.dev>
References: <185589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185589/commits/6eaabd29a3c87c8c0155352faffd81944ed36e6e
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/johndoh/roundcube-contextmenu
https://github.com/johndoh/roundcube-contextmenu/releases/tag/3.3.1
---
 .../servers/roundcube/plugins/contextmenu/default.nix | 11 +++++++++++
 pkgs/servers/roundcube/plugins/plugins.nix            |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/servers/roundcube/plugins/contextmenu/default.nix

diff --git a/pkgs/servers/roundcube/plugins/contextmenu/default.nix b/pkgs/servers/roundcube/plugins/contextmenu/default.nix
new file mode 100644
index 000000000000..90f130a83f94
--- /dev/null
+++ b/pkgs/servers/roundcube/plugins/contextmenu/default.nix
@@ -0,0 +1,11 @@
+{ roundcubePlugin, fetchzip }:
+
+roundcubePlugin rec {
+  pname = "contextmenu";
+  version = "3.3.1";
+
+  src = fetchzip {
+    url = "https://github.com/johndoh/roundcube-contextmenu/archive/refs/tags/${version}.tar.gz";
+    sha256 = "0aya3nv8jwfvd9rlvxfxnyfpdcpw858745xal362l3zzkbkhcrmb";
+  };
+}
diff --git a/pkgs/servers/roundcube/plugins/plugins.nix b/pkgs/servers/roundcube/plugins/plugins.nix
index a9c73874b69e..72738eb4c407 100644
--- a/pkgs/servers/roundcube/plugins/plugins.nix
+++ b/pkgs/servers/roundcube/plugins/plugins.nix
@@ -6,5 +6,6 @@
   roundcubePlugin = callPackage ./roundcube-plugin.nix { };
 
   carddav = callPackage ./carddav { };
+  contextmenu = callPackage ./contextmenu { };
   persistent_login = callPackage ./persistent_login { };
 }
