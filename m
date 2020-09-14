From: "Daniel Fullmer" <danielrf12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] chromium-extensions.bypass-paywalls: init at 1.7.5
Date: Mon, 14 Sep 2020 22:51:13 +0000
Message-ID: <98014.patch.ae13a1e9ca52@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014/commits/ae13a1e9ca52fe122bb301362828369a9ec076e4
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/chromium-extensions/default.nix     |  2 ++
 .../extensions/bypass-paywalls/default.nix    | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/misc/chromium-extensions/extensions/bypass-paywalls/default.nix

diff --git a/pkgs/misc/chromium-extensions/default.nix b/pkgs/misc/chromium-extensions/default.nix
index d0e028037cb0..da36f6a85e47 100644
--- a/pkgs/misc/chromium-extensions/default.nix
+++ b/pkgs/misc/chromium-extensions/default.nix
@@ -2,6 +2,8 @@
 let
   inherit (import ./build-chromium-extension.nix { inherit stdenv pkgs; }) buildChromiumExtension;
 in {
+  bypass-paywalls = pkgs.callPackage ./extensions/bypass-paywalls { inherit buildChromiumExtension; };
+
   decentraleyes = pkgs.callPackage ./extensions/decentraleyes { inherit buildChromiumExtension; };
 
   https-everywhere = pkgs.callPackage ./extensions/https-everywhere { inherit buildChromiumExtension; };
diff --git a/pkgs/misc/chromium-extensions/extensions/bypass-paywalls/default.nix b/pkgs/misc/chromium-extensions/extensions/bypass-paywalls/default.nix
new file mode 100644
index 000000000000..d709f6920327
--- /dev/null
+++ b/pkgs/misc/chromium-extensions/extensions/bypass-paywalls/default.nix
@@ -0,0 +1,26 @@
+{ buildChromiumExtension, fetchFromGitHub, p7zip }:
+
+buildChromiumExtension rec {
+  pname = "bypass-paywalls";
+  version = "1.7.5";
+
+  src = fetchFromGitHub {
+    owner = "iamadamdev";
+    repo = "bypass-paywalls-chrome";
+    rev = "v${version}";
+    sha256 = "1invkzd5q21jranaaqmi975v8m4ar5x4wx11ylsvz3mrs3dv7ah8";
+  };
+
+  nativeBuildInputs = [ p7zip ];
+
+  buildPhase = ''
+    cd ./build
+    source ./build.sh
+  '';
+
+  preInstall = ''
+    tmpout=$(mktemp -d)
+    7z x -o$tmpout output/bypass-paywalls.crx
+    cd $tmpout
+  '';
+}
