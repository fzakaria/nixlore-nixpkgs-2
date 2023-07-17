From: "dariof4" <dazedtank@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] creep2: init at unstable-2021-03-25
Date: Mon, 17 Jul 2023 11:38:22 +0000
Message-ID: <243959.patch.10cf73beedd1@nixpkgs.nixlore.dev>
In-Reply-To: <243959@nixpkgs.nixlore.dev>
References: <243959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243959/commits/10cf73beedd16c817f34d46056eb6d394854fda3
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/creep2/default.nix | 44 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/data/fonts/creep2/default.nix

diff --git a/pkgs/data/fonts/creep2/default.nix b/pkgs/data/fonts/creep2/default.nix
new file mode 100644
index 000000000000..5d47e5864907
--- /dev/null
+++ b/pkgs/data/fonts/creep2/default.nix
@@ -0,0 +1,44 @@
+{ lib, stdenv, fetchFromGitHub, libfaketime
+, xorg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "creep2";
+  version = "unstable-2021-03-25";
+
+  src = fetchFromGitHub {
+    owner = "raymond-w-ko";
+    repo = pname;
+    rev = "69dc0de03d89f31b8074981cec0be45d4aceb245";
+    sha256 = "sha256-iVppvnqgui/KUZTqYeEX9Qw8k325ix40+AVG49qmGVw=";
+  };
+
+  nativeBuildInputs = [ libfaketime xorg.fonttosfnt xorg.mkfontscale ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    faketime -f "1970-01-01 00:00:01" fonttosfnt -g 2 -m 2 -o creep2.otb creep2-11.bdf
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 creep2.otb creep2-11.bdf -t "$out/share/fonts/misc/"
+    insll -Dm644 creep2.ttf -t "$out/share/fonts/truetype"
+    mkfontdir "$out/share/fonts/misc"
+    mkfontscale "$out/share/fonts/truetype"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A copy of the 'creep' font by romeovs but with a strict character bounding box";
+    homepage = "https://github.com/raymond-w-ko/creep2";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ dariof4 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9396693bd5c0..b899cf7d372f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28710,6 +28710,8 @@ with pkgs;
 
   creep = callPackage ../data/fonts/creep { };
 
+  creep2 = callPackage ../data/fonts/creep2 { };
+
   crimson = callPackage ../data/fonts/crimson { };
 
   crimson-pro = callPackage ../data/fonts/crimson-pro { };
