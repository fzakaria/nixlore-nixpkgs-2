From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcubePlugins.custom_from: init at 1.6.6
Date: Fri, 04 Mar 2022 05:49:15 +0000
Message-ID: <162716.patch.31a9917ad28c@nixpkgs.nixlore.dev>
In-Reply-To: <162716@nixpkgs.nixlore.dev>
References: <162716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162716/commits/31a9917ad28cb6c0d4b27057d7d03886d86d964c
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/roundcube/plugins/custom_from/default.nix | 11 +++++++++++
 pkgs/servers/roundcube/plugins/plugins.nix            |  1 +
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/servers/roundcube/plugins/custom_from/default.nix

diff --git a/pkgs/servers/roundcube/plugins/custom_from/default.nix b/pkgs/servers/roundcube/plugins/custom_from/default.nix
new file mode 100644
index 000000000000..d7b87a795e8a
--- /dev/null
+++ b/pkgs/servers/roundcube/plugins/custom_from/default.nix
@@ -0,0 +1,11 @@
+{ roundcubePlugin, fetchzip }:
+
+roundcubePlugin rec {
+  pname = "custom_from";
+  version = "1.6.6";
+
+  src = fetchzip {
+    url = "https://github.com/r3c/custom_from/archive/refs/tags/${version}.zip";
+    hash = "sha256-QvMYwFWY0BZOkzhDtW7XJ77i5mVkDNAiN4JBdsCuUy0=";
+  };
+}
diff --git a/pkgs/servers/roundcube/plugins/plugins.nix b/pkgs/servers/roundcube/plugins/plugins.nix
index 2de2ff736496..8e986f056f25 100644
--- a/pkgs/servers/roundcube/plugins/plugins.nix
+++ b/pkgs/servers/roundcube/plugins/plugins.nix
@@ -7,6 +7,7 @@
 
   carddav = callPackage ./carddav { };
   contextmenu = callPackage ./contextmenu { };
+  custom_from = callPackage ./custom_from { };
   persistent_login = callPackage ./persistent_login { };
   thunderbird_labels = callPackage ./thunderbird_labels { };
 }
