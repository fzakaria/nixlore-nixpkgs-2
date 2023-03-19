From: "Ivan Bushchik" <ivabus@ivabus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cargo-makima: init at 0.1.1
Date: Sun, 19 Mar 2023 17:10:36 +0000
Message-ID: <222047.patch.68257962e9ce@nixpkgs.nixlore.dev>
In-Reply-To: <222047@nixpkgs.nixlore.dev>
References: <222047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222047/commits/68257962e9ce8b5a9bbd9e2acf5019539e521d50
X-GitHub-Login: ivabus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/rust/cargo-makima/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/development/tools/rust/cargo-makima/default.nix

diff --git a/pkgs/development/tools/rust/cargo-makima/default.nix b/pkgs/development/tools/rust/cargo-makima/default.nix
new file mode 100644
index 000000000000..faf2dc352189
--- /dev/null
+++ b/pkgs/development/tools/rust/cargo-makima/default.nix
@@ -0,0 +1,13 @@
+{ lib, rustPlatform, fetchCrate }:
+
+ rustPlatform.buildRustPackage rec {
+   pname = "cargo-makima";
+   version = "0.1.1";
+
+   src = fetchCrate {
+     inherit pname version;
+     sha256 = "sha256-hqt2c3vHmjl1m98EGzwwCbM+9SZuJ5v6IlNLk0GgEEA";
+   };
+
+   cargoSha256 = "sha256-+mYz0S1TMolXf0u6Q69SHG+ZPe/wR6I+ugMoOhzSwNg=";
+ }
