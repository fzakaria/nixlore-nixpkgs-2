From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfortivpn-webview: init at 1.1.2
Date: Sat, 15 Jul 2023 23:03:52 +0000
Message-ID: <243740.patch.864d53643ed0@nixpkgs.nixlore.dev>
In-Reply-To: <243740@nixpkgs.nixlore.dev>
References: <243740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243740/commits/864d53643ed0221614320e319083d18ffa411bf6
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openfortivpn-webview/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/networking/openfortivpn-webview/default.nix

diff --git a/pkgs/tools/networking/openfortivpn-webview/default.nix b/pkgs/tools/networking/openfortivpn-webview/default.nix
new file mode 100644
index 000000000000..d28c1b47f666
--- /dev/null
+++ b/pkgs/tools/networking/openfortivpn-webview/default.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, qmake
+, qtbase
+, qtwebengine
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openfortivpn-webview";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "gm-vm";
+    repo = pname;
+    rev = "607dc949730f24611a6dba6c5c6cb9a5669fd7ac";
+    hash = "sha256-BNotbb2pL7McBm0SQwcgEvjgS2GId4HVaxWUz/ODs6w=";
+  };
+
+  sourceRoot = "source/openfortivpn-webview-qt";
+
+  nativeBuildInputs = [ qmake wrapQtAppsHook ];
+  buildInputs = [ qtwebengine ];
+
+  installPhase = "install -Dm755 ${pname} -t $out/bin";
+
+  meta = with lib; {
+    description = "Application to perform the SAML single sing-on and easily retrieve the SVPNCOOKIE needed by openfortivpn.";
+    homepage = "https://github.com/gm-vm/openfortivpn-webview";
+    license = licenses.mit;
+    maintainers = with maintainers; [ luz ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aab96ffb2ac2..8b9a8e31f6ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10961,6 +10961,8 @@ with pkgs;
 
   openfortivpn = callPackage ../tools/networking/openfortivpn { };
 
+  openfortivpn-webview = qt6Packages.callPackage ../tools/networking/openfortivpn-webview { };
+
   opensnitch = callPackage ../tools/networking/opensnitch/daemon.nix {
     # Build currently fails on Go > 1.18
     # See https://github.com/evilsocket/opensnitch/issues/851
