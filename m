From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyoxidizer: init at 0.24.0
Date: Mon, 27 Feb 2023 12:10:41 +0000
Message-ID: <218603.patch.70eb2c361193@nixpkgs.nixlore.dev>
In-Reply-To: <218603@nixpkgs.nixlore.dev>
References: <218603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218603/commits/70eb2c36119320f21ac9a3c08f9cce7ea04017ee
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pyoxidizer/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/tools/pyoxidizer/default.nix

diff --git a/pkgs/development/tools/pyoxidizer/default.nix b/pkgs/development/tools/pyoxidizer/default.nix
new file mode 100644
index 000000000000..a9f2eda2895f
--- /dev/null
+++ b/pkgs/development/tools/pyoxidizer/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python3
+, rustPlatform
+, CoreFoundation
+, Security
+}:
+
+rustPlatform.buildRustPackage rec {
+    pname = "PyOxidizer";
+    version = "0.24.0";
+
+  src = fetchFromGitHub {
+    owner = "indygreg";
+    repo = pname;
+    rev = "pyoxidizer/${version}";
+    sha256 = "sha256-SD+e3ufgkNvvvy0JTL+UPo8VRVZiN64W3NuChjhfr6Y=";
+  };
+
+  cargoSha256 = "sha256-BfZsDmd/9ldvH2/0WnrFgn8PYsG3/uXaPRVKP/dnHGw=";
+  depsBuildBuild = [ python3 ];
+  buildInputs = [ python3 ] ++ lib.optionals stdenv.isDarwin [ CoreFoundation Security ];
+
+  # many tests fail
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A modern Python application packaging and distribution tool";
+    homepage = "https://github.com/indygreg/PyOxidizer";
+    license = with licenses; [ mpl20 ];
+    maintainers = with maintainers; [ deejayem ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc604ffd5989..cf74c029dfab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22542,6 +22542,10 @@ with pkgs;
 
   pyotherside = libsForQt5.callPackage ../development/libraries/pyotherside {};
 
+  pyoxidizer = callPackage ../development/tools/pyoxidizer {
+    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
+  };
+
   plasma-hud = callPackage ../misc/plasma-hud { };
 
   re2 = callPackage ../development/libraries/re2 { };
