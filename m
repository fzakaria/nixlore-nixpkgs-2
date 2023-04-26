From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireguard-vanity-address: init at 0.4.0
Date: Wed, 26 Apr 2023 04:02:23 +0000
Message-ID: <228258.patch.3b907b55ecf3@nixpkgs.nixlore.dev>
In-Reply-To: <228258@nixpkgs.nixlore.dev>
References: <228258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228258/commits/3b907b55ecf39f3fca53a14068a08f0fe2030b3e
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wireguard-vanity-address/default.nix      | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/networking/wireguard-vanity-address/default.nix

diff --git a/pkgs/tools/networking/wireguard-vanity-address/default.nix b/pkgs/tools/networking/wireguard-vanity-address/default.nix
new file mode 100644
index 000000000000..74975e52b633
--- /dev/null
+++ b/pkgs/tools/networking/wireguard-vanity-address/default.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchFromGitHub, rustPlatform, Security }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wireguard-vanity-address";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "warner";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-SjzcVIQ9HwhP6Y/uCwXGSdZgrYcUQ9kE/Bow8pyOKNo=";
+  };
+
+  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
+
+  cargoHash = "sha256-0bkyopkssqH0vfaWkFC3dV2o7Q3EuDEOM8JvRB9ekLU=";
+
+  meta = with lib; {
+    description = "Find Wireguard VPN keypairs with a specific readable string";
+    homepage = "https://github.com/warner/wireguard-vanity-address";
+    license = licenses.mit;
+    maintainers = with maintainers; [ bcc32 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6827e87d82f..f0b4af17c353 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13458,6 +13458,10 @@ with pkgs;
 
   wireguard-tools = callPackage ../tools/networking/wireguard-tools { };
 
+  wireguard-vanity-address = callPackage ../tools/networking/wireguard-vanity-address {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   wireproxy = callPackage ../tools/networking/wireproxy { };
 
   wiringpi = callPackage ../os-specific/linux/wiringpi { };
