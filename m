From: "Stephane Schitter" <stephane@frozenkiwi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcubePlugins.thunderbird_labels: init at 1.6.0
Date: Sun, 07 Aug 2022 20:01:37 +0000
Message-ID: <185587.patch.6412c1e483cd@nixpkgs.nixlore.dev>
In-Reply-To: <185587@nixpkgs.nixlore.dev>
References: <185587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185587/commits/6412c1e483cdf5ba87ee5f9a4d0e76d1dd9f98cf
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mike-kfed/roundcube-thunderbird_labels
https://github.com/mike-kfed/roundcube-thunderbird_labels/releases/tag/v1.6.0
---
 pkgs/servers/roundcube/plugins/plugins.nix            |  1 +
 .../roundcube/plugins/thunderbird_labels/default.nix  | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix

diff --git a/pkgs/servers/roundcube/plugins/plugins.nix b/pkgs/servers/roundcube/plugins/plugins.nix
index a9c73874b69e..21fe2fa22bbe 100644
--- a/pkgs/servers/roundcube/plugins/plugins.nix
+++ b/pkgs/servers/roundcube/plugins/plugins.nix
@@ -7,4 +7,5 @@
 
   carddav = callPackage ./carddav { };
   persistent_login = callPackage ./persistent_login { };
+  thunderbird_labels = callPackage ./thunderbird_labels { };
 }
diff --git a/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix b/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix
new file mode 100644
index 000000000000..f2087056488d
--- /dev/null
+++ b/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix
@@ -0,0 +1,11 @@
+{ roundcubePlugin, fetchzip }:
+
+roundcubePlugin rec {
+  pname = "thunderbird_labels";
+  version = "1.6.0";
+
+  src = fetchzip {
+    url = "https://github.com/mike-kfed/roundcube-thunderbird_labels/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "09hh3d0n12b8ywkazh8kj3xgn128k35hyjhpa98c883b6b9y8kif";
+  };
+}
