From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitesur-wallpapers: init at 1.0
Date: Tue, 29 Mar 2022 15:37:14 +0000
Message-ID: <166269.patch.927d83e62fa3@nixpkgs.nixlore.dev>
In-Reply-To: <166269@nixpkgs.nixlore.dev>
References: <166269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166269/commits/927d83e62fa342e39ab6922043e5c693c938010e
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../data/misc/whitesur-wallpapers/default.nix | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/data/misc/whitesur-wallpapers/default.nix

diff --git a/pkgs/data/misc/whitesur-wallpapers/default.nix b/pkgs/data/misc/whitesur-wallpapers/default.nix
new file mode 100644
index 000000000000..a3b4f9e498cf
--- /dev/null
+++ b/pkgs/data/misc/whitesur-wallpapers/default.nix
@@ -0,0 +1,35 @@
+{ bash, fetchFromGitHub, lib, stdenvNoCC }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "WhiteSur-wallpapers";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "vinceliuice";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-76oxSsjK5vuGgb1wQOEXNi/76e9yqHQoXxANqzrkbl8=";
+  };
+
+  nativeBuildInputs = [ bash ];
+
+  installPhase = ''
+    runHook preInstall
+
+    export HOME=$(mktemp -d)
+    bash install-wallpapers.sh
+    mkdir -p $out
+    mv $HOME/.local/share $out
+    rm -rf $HOME
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "WhiteSur wallpapers";
+    homepage = "https://github.com/vinceliuice/WhiteSur-wallpapers";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ sei40kr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index beb691016b65..8219a8bb9616 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24596,6 +24596,8 @@ with pkgs;
 
   whitesur-icon-theme = callPackage ../data/icons/whitesur-icon-theme { };
 
+  whitesur-wallpapers = callPackage ../data/misc/whitesur-wallpapers { };
+
   wireless-regdb = callPackage ../data/misc/wireless-regdb { };
 
   work-sans  = callPackage ../data/fonts/work-sans { };
