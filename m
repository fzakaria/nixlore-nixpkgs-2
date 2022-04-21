From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kroki-server: init at 0.17.0
Date: Thu, 21 Apr 2022 22:40:02 +0000
Message-ID: <169643.patch.fb0d38e797bf@nixpkgs.nixlore.dev>
In-Reply-To: <169643@nixpkgs.nixlore.dev>
References: <169643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169643/commits/fb0d38e797bf5e8e4a7277fe5597da42e9da73ff
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/kroki-server/default.nix | 37 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/graphics/kroki-server/default.nix

diff --git a/pkgs/tools/graphics/kroki-server/default.nix b/pkgs/tools/graphics/kroki-server/default.nix
new file mode 100644
index 000000000000..a8cce24e2d0f
--- /dev/null
+++ b/pkgs/tools/graphics/kroki-server/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, fetchurl
+, makeWrapper
+, writeShellScript
+, jre
+}:
+
+stdenv.mkDerivation rec {
+  pname = "kroki-server";
+  version = "0.17.0";
+
+  src = fetchurl {
+    url = "https://github.com/yuzutech/kroki/releases/download/v${version}/kroki-server-v${version}.jar";
+    hash = "sha256-s+wLhKsdC5U/YQpzHRY9PdLsU94HxzkZU9ke3XJYQ6g=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    makeWrapper ${jre}/bin/java $out/bin/kroki-server \
+      --add-flags "-jar ${src}"
+  '';
+
+  meta = with lib; {
+    description = "Creates diagrams from textual descriptions";
+    homepage = "https://github.com/yuzutech/kroki";
+    license = licenses.mit;
+    maintainers = with teams; iog.members;
+    inherit (jre.meta) platforms;
+  };
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 434d94509ab4..d8471fdb0e0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3730,6 +3730,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  kroki-server = callPackage ../tools/graphics/kroki-server/default.nix { };
+
   lapce = callPackage ../applications/editors/lapce { };
 
   lcdproc = callPackage ../servers/monitoring/lcdproc { };
