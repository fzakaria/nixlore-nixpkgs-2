From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos-generate-config: move binary to main.rs
Date: Tue, 23 Jun 2020 12:18:18 +0000
Message-ID: <91353.patch.c53b19a92edd@nixpkgs.nixlore.dev>
In-Reply-To: <91353@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353/commits/c53b19a92edd5d4305c760d1de98c4991f0b750d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see us needing any additional binaries for this, so a folder
dedicated to a single binary seems weird.
---
 .../installer/tools/nixos-generate-config/Cargo.toml      | 2 +-
 .../installer/tools/nixos-generate-config/src/bin/main.rs | 8 --------
 .../installer/tools/nixos-generate-config/src/main.rs     | 7 +++++++
 3 files changed, 8 insertions(+), 9 deletions(-)
 delete mode 100644 nixos/modules/installer/tools/nixos-generate-config/src/bin/main.rs
 create mode 100644 nixos/modules/installer/tools/nixos-generate-config/src/main.rs

diff --git a/nixos/modules/installer/tools/nixos-generate-config/Cargo.toml b/nixos/modules/installer/tools/nixos-generate-config/Cargo.toml
index 8f6a52aeaee2..79f3728abcd9 100644
--- a/nixos/modules/installer/tools/nixos-generate-config/Cargo.toml
+++ b/nixos/modules/installer/tools/nixos-generate-config/Cargo.toml
@@ -8,4 +8,4 @@ simple-error = "0.2"
 
 [[bin]]
 name = "nixos-generate-config"
-path = "src/bin/main.rs"
+path = "src/main.rs"
diff --git a/nixos/modules/installer/tools/nixos-generate-config/src/bin/main.rs b/nixos/modules/installer/tools/nixos-generate-config/src/bin/main.rs
deleted file mode 100644
index 64e8cea2d9b9..000000000000
--- a/nixos/modules/installer/tools/nixos-generate-config/src/bin/main.rs
+++ /dev/null
@@ -1,8 +0,0 @@
-use nixos_generate_config::run_app;
-use std::env;
-use std::process::exit;
-
-pub fn main() {
-    let args: Vec<_> = env::args().collect();
-    exit(run_app(&args))
-}
diff --git a/nixos/modules/installer/tools/nixos-generate-config/src/main.rs b/nixos/modules/installer/tools/nixos-generate-config/src/main.rs
new file mode 100644
index 000000000000..f20f9125f857
--- /dev/null
+++ b/nixos/modules/installer/tools/nixos-generate-config/src/main.rs
@@ -0,0 +1,7 @@
+use nixos_generate_config::run_app;
+
+pub fn main() {
+    let args: Vec<String> = std::env::args().collect();
+
+    std::process::exit(run_app(&args))
+}
