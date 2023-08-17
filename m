From: "Mukilan Thiyagarajan" <mukilan@igalia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: also patch binaries in bin/gcc-ld/
Date: Thu, 17 Aug 2023 07:28:27 +0000
Message-ID: <249695.patch.dae2d2d037db@nixpkgs.nixlore.dev>
In-Reply-To: <249695@nixpkgs.nixlore.dev>
References: <249695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249695/commits/dae2d2d037db778aab6bb11dabecfe2317975457
X-GitHub-Login: mukilan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These binaries are used when we compile with -Zgcc-ld=ldd

Fixes #220717

Signed-off-by: Mukilan Thiyagarajan <mukilan@igalia.com>
---
 .../rust/rustup/0001-dynamically-patchelf-binaries.patch    | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
index 2b191031da60..c0d30ab8e2ff 100644
--- a/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
+++ b/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch
@@ -10,13 +10,15 @@ index 73a533b5..408ab815 100644
                  }
                  "dir" => {
                      if self.copy {
-@@ -135,6 +136,29 @@ fn components(&self) -> Vec<String> {
+@@ -135,6 +136,31 @@ fn components(&self) -> Vec<String> {
      }
  }
  
 +fn nix_patchelf_if_needed(dest_path: &Path, src_path: &Path) {
 +    let (is_bin, is_lib) = if let Some(p) = src_path.parent() {
-+        (p.ends_with("bin") || p.ends_with("libexec"), p.ends_with("lib"))
++        let bin_dirs = ["bin", "libexec", "gcc-ld"];
++        let is_bin = bin_dirs.iter().any(|dir| p.ends_with(dir));
++        (is_bin, p.ends_with("lib"))
 +    } else {
 +        (false, false)
 +    };
