From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rathole: init at 0.4.3
Date: Sat, 06 Aug 2022 08:45:31 +0000
Message-ID: <185388.patch.e5cc482c7f8b@nixpkgs.nixlore.dev>
In-Reply-To: <185388@nixpkgs.nixlore.dev>
References: <185388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185388/commits/e5cc482c7f8b825edaaaac2ebe54234c996ff444
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/rathole/default.nix | 34 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 +++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/networking/rathole/default.nix

diff --git a/pkgs/tools/networking/rathole/default.nix b/pkgs/tools/networking/rathole/default.nix
new file mode 100644
index 000000000000..74eb894f0d0f
--- /dev/null
+++ b/pkgs/tools/networking/rathole/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, openssl
+, CoreServices
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "rathole";
+  version = "0.4.3";
+
+  src = fetchFromGitHub {
+    owner = "rapiz1";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-gqWgx03mUk6+9K4Yw5PHEBwFxsOR+48wvngT+wQnN1k=";
+  };
+
+  cargoSha256 = "sha256-dafOgZtiszkoi97PpAVMtdvJd5O3EK9hDVNLJ32FYzE=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ] ++ lib.optional stdenv.isDarwin [ CoreServices ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = with lib; {
+    description = "A lightweight and high-performance reverse proxy for NAT traversal, written in Rust";
+    homepage = "https://github.com/rapiz1/rathole";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b3a99113651..b31107ad96d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16524,6 +16524,10 @@ with pkgs;
 
   ran = callPackage ../servers/http/ran { };
 
+  rathole = callPackage ../tools/networking/rathole {
+    inherit (darwin.apple_sdk.frameworks) CoreServices;
+  };
+
   retry = callPackage ../tools/system/retry { };
 
   rizin = pkgs.callPackage ../development/tools/analysis/rizin { };
