From: "kekrby" <kekrby@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/tools/networking/partialzip-rs: init at 1.1.1
Date: Sat, 27 Aug 2022 09:42:33 +0000
Message-ID: <188478.patch.3e45231ae739@nixpkgs.nixlore.dev>
In-Reply-To: <188478@nixpkgs.nixlore.dev>
References: <188478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188478/commits/3e45231ae739e9cf15ad3d76a18f82c7fc17ebbe
X-GitHub-Login: kekrby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/partialzip-rs/default.nix      | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/networking/partialzip-rs/default.nix

diff --git a/pkgs/tools/networking/partialzip-rs/default.nix b/pkgs/tools/networking/partialzip-rs/default.nix
new file mode 100644
index 000000000000..63b75b27f4be
--- /dev/null
+++ b/pkgs/tools/networking/partialzip-rs/default.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, fetchCrate, openssl, pkg-config }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "partialzip-rs";
+  version = "1.1.1";
+
+  src = fetchCrate {
+    inherit version;
+
+    crateName = "partialzip";
+    sha256 = "sha256-zQsWOwGQCvKWoZRVNU7uqqqF9X8gJKySpPYYKvKp26k=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  cargoHash = "sha256-wObpzJ+2kqz7iHTNlofXriuiGYjhXhIrx5vP91rTc9g=";
+
+  # Tests use the internet and therefore fail
+  doCheck = false;
+
+  meta.license = lib.licenses.mpl20;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a33fec2190f2..705238b604ba 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1305,6 +1305,8 @@ with pkgs;
 
   ocs-url = libsForQt5.callPackage ../tools/misc/ocs-url { };
 
+  partialzip-rs = callPackage ../tools/networking/partialzip-rs { };
+
   pferd = callPackage ../tools/misc/pferd {};
 
   q = callPackage ../tools/networking/q {};
