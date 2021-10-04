From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgpu: rename to wgpu-utils, use upstream tag
Date: Mon, 04 Oct 2021 18:33:24 +0000
Message-ID: <140508.patch.2e3b19b81d46@nixpkgs.nixlore.dev>
In-Reply-To: <140508@nixpkgs.nixlore.dev>
References: <140508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140508/commits/2e3b19b81d46ae9748d9d936c252e6e88c3157fb
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wgpu-utils/default.nix | 36 ++++++++++++++++++++++
 pkgs/tools/graphics/wgpu/default.nix       | 36 ----------------------
 pkgs/top-level/all-packages.nix            |  2 +-
 3 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/tools/graphics/wgpu-utils/default.nix
 delete mode 100644 pkgs/tools/graphics/wgpu/default.nix

diff --git a/pkgs/tools/graphics/wgpu-utils/default.nix b/pkgs/tools/graphics/wgpu-utils/default.nix
new file mode 100644
index 000000000000..737f7132212c
--- /dev/null
+++ b/pkgs/tools/graphics/wgpu-utils/default.nix
@@ -0,0 +1,36 @@
+{ lib, rustPlatform, fetchFromGitHub, pkg-config, makeWrapper, vulkan-loader }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wgpu-utils";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "gfx-rs";
+    repo = "wgpu";
+    rev = "utils-${version}";
+    sha256 = "sha256-bOUcLtT5iPZuUgor2d/pJQ4Y+I1LMzREgj1cwLAvd+s=";
+  };
+
+  cargoSha256 = "sha256-SSEG8JApQrgP7RWlXqb+xuy482oQZ5frE2IaVMruuG0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  # Tests fail, as the Nix sandbox doesn't provide an appropriate adapter (e.g. Vulkan).
+  doCheck = false;
+
+  postInstall = ''
+    wrapProgram $out/bin/wgpu-info \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
+  '';
+
+  meta = with lib; {
+    description = "Safe and portable GPU abstraction in Rust, implementing WebGPU API.";
+    homepage = "https://wgpu.rs/";
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ erictapen ];
+    mainProgram = "wgpu-info";
+  };
+}
diff --git a/pkgs/tools/graphics/wgpu/default.nix b/pkgs/tools/graphics/wgpu/default.nix
deleted file mode 100644
index 31933000bf96..000000000000
--- a/pkgs/tools/graphics/wgpu/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub, pkg-config, makeWrapper, vulkan-loader }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wgpu";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "gfx-rs";
-    repo = pname;
-    rev = "9da5c1d3a026c275feb57606b8c8d61f82b43386";
-    sha256 = "sha256-DcIMP06tlMxI16jqpKqei32FY8h7z41Nvygap2MQC8A=";
-  };
-
-  cargoSha256 = "sha256-3gtIx337IP5t4nYGysOaU7SZRJrvVjYXN7mAqGbVlo8=";
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-
-  # Tests fail, as the Nix sandbox doesn't provide an appropriate adapter (e.g. Vulkan).
-  doCheck = false;
-
-  postInstall = ''
-    wrapProgram $out/bin/wgpu-info \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}
-  '';
-
-  meta = with lib; {
-    description = "Safe and portable GPU abstraction in Rust, implementing WebGPU API.";
-    homepage = "https://wgpu.rs/";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ erictapen ];
-    mainProgram = "wgpu-info";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8255d86d4b63..c4f3a7f06e82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10500,7 +10500,7 @@ with pkgs;
     });
   };
 
-  wgpu = callPackage ../tools/graphics/wgpu { };
+  wgpu-utils = callPackage ../tools/graphics/wgpu-utils { };
 
   wg-bond = callPackage ../applications/networking/wg-bond { };
 
