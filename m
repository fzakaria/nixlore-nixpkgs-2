From: "Daniel Bretoi" <daniel@bretoi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] id3tool: init at 1.2a
Date: Sat, 29 Jan 2022 15:09:26 +0000
Message-ID: <157290.patch.42f9a338a675@nixpkgs.nixlore.dev>
In-Reply-To: <157290@nixpkgs.nixlore.dev>
References: <157290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157290/commits/42f9a338a67521bcc77e785b9c84801d3db11659
X-GitHub-Login: danielb2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/id3tool/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/applications/audio/id3tool/default.nix

diff --git a/pkgs/applications/audio/id3tool/default.nix b/pkgs/applications/audio/id3tool/default.nix
new file mode 100644
index 000000000000..9c7b385fa19e
--- /dev/null
+++ b/pkgs/applications/audio/id3tool/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, lib, fetchurl }:
+
+stdenv.mkDerivation {
+  name = "id3tool-1.2a";
+  src = fetchurl {
+    url = "http://nekohako.xware.cx/id3tool/id3tool-1.2a.tar.gz";
+    sha256 = "eQjWbFqr4qU66AGegjT0IxSF2Avksv5yydBAE8/xyuw=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv id3tool $out/bin
+  '';
+
+  meta = with lib; {
+    description = "ID3 editing tool";
+    homepage = "http://nekohako.xware.cx/id3tool/";
+    license = licenses.bsd3;
+    platforms = with platforms; linux ++ darwin;
+  };
+}
