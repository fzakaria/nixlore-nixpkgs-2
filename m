From: "Stephane Schitter" <stephane@frozenkiwi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcubePlugins:thunderbird_labels: init at 1.4.11
Date: Mon, 25 Jul 2022 23:52:10 +0000
Message-ID: <182894.patch.9fab359d78fe@nixpkgs.nixlore.dev>
In-Reply-To: <182894@nixpkgs.nixlore.dev>
References: <182894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182894/commits/9fab359d78fef41417bbd4ee64e680d892ebb970
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 000000000000..19d1c340ce51
--- /dev/null
+++ b/pkgs/servers/roundcube/plugins/thunderbird_labels/default.nix
@@ -0,0 +1,11 @@
+{ roundcubePlugin, fetchzip }:
+
+roundcubePlugin rec {
+  pname = "thunderbird_labels";
+  version = "1.4.11";
+
+  src = fetchzip {
+    url = "https://github.com/mike-kfed/roundcube-thunderbird_labels/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "1agnj4lsy6bcqvxyrf2vv63fsxhr6sjn5z8qkkb8yp8fjmmn4fbx";
+  };
+}
