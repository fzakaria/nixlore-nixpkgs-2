From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lady-heather: init at 5.0
Date: Mon, 12 Apr 2021 01:21:54 +0000
Message-ID: <119199.patch.8ebc0a9f396e@nixpkgs.nixlore.dev>
In-Reply-To: <119199@nixpkgs.nixlore.dev>
References: <119199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119199/commits/8ebc0a9f396e5a06dd59af3672f5bd4a6b9232c5
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electronics/lady-heather/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/lady-heather/default.nix

diff --git a/pkgs/applications/science/electronics/lady-heather/default.nix b/pkgs/applications/science/electronics/lady-heather/default.nix
new file mode 100644
index 000000000000..751bb6563848
--- /dev/null
+++ b/pkgs/applications/science/electronics/lady-heather/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, fetchurl
+, stdenv
+, unzip
+, xorg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lady-heather";
+  version = "5.0";
+
+  src = fetchurl {
+    url = "http://www.ke5fx.com/heather/heatherx11.zip";
+    sha256 = "1qx2gdh87nqn49xlhz4dbyq5anmgzqwp0w47pfics60v9bp8sr57";
+  };
+
+  nativeBuildInputs = [
+    unzip
+  ];
+
+  buildInputs = [
+    xorg.libX11
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp heather $out/bin
+    cp heather.xpm $out/bin
+    cp heather.xbm $out/bin
+    cp *.wav $out/bin
+    cp heather.cal $out/bin
+  '';
+
+  meta = with lib; {
+    description = "This program monitors and controls the operation of various GPS-disciplined frequency standards.";
+    homepage = "http://www.ke5fx.com/heather/readme.htm";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthuszagh ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d7d9774f0a1..5d7880b88a56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2673,6 +2673,8 @@ in
 
   languagetool = callPackage ../tools/text/languagetool {  };
 
+  lady-heather = callPackage ../applications/science/electronics/lady-heather { };
+
   lepton = callPackage ../tools/graphics/lepton { };
 
   lexicon = callPackage ../tools/admin/lexicon { };
