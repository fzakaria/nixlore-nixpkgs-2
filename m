From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazecor: init at 1.3.2
Date: Tue, 12 Sep 2023 10:15:25 +0000
Message-ID: <254716.patch.bb4f1c410f3d@nixpkgs.nixlore.dev>
In-Reply-To: <254716@nixpkgs.nixlore.dev>
References: <254716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254716/commits/bb4f1c410f3deb1afc1794c5cac54f8bc9e9c3e8
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazecor/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/ba/bazecor/package.nix

diff --git a/pkgs/by-name/ba/bazecor/package.nix b/pkgs/by-name/ba/bazecor/package.nix
new file mode 100644
index 000000000000..efc62cf353d8
--- /dev/null
+++ b/pkgs/by-name/ba/bazecor/package.nix
@@ -0,0 +1,22 @@
+{ lib
+, appimageTools
+, fetchurl
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "bazecor";
+  version = "1.3.2";
+
+  src = fetchurl {
+    url = "https://github.com/Dygmalab/Bazecor/releases/download/bazecor-${version}/Bazecor-${version}-x64.AppImage";
+    hash = "sha256-afalUj3EqHX6ctCZgwGRf4kqv9AeVS+PAaBA4iK9jKk=";
+  };
+
+  meta = with lib; {
+    description = "Graphical configurator for Dygma Products";
+    homepage = "https://github.com/Dygmalab/Bazecor";
+    changelog = "https://github.com/Dygmalab/Bazecor/releases/tag/bazecor-${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ kashw2 ];
+  };
+}
