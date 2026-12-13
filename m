From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] irori-unwrapped: link with lld to reduce size
Date: Sun, 13 Dec 2026 04:44:33 +0000
Message-ID: <601674.patch.04315c3cc57d@nixpkgs.nixlore.dev>
In-Reply-To: <601674@nixpkgs.nixlore.dev>
References: <601674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601674/commits/04315c3cc57da467f4b189722b4c0ff634746cdf
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irori-unwrapped/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ir/irori-unwrapped/package.nix b/pkgs/by-name/ir/irori-unwrapped/package.nix
index cb261851c2a9..743fe1c9a763 100644
--- a/pkgs/by-name/ir/irori-unwrapped/package.nix
+++ b/pkgs/by-name/ir/irori-unwrapped/package.nix
@@ -21,6 +21,7 @@
   libarchive,
   libxcb,
   libxkbcommon,
+  llvmPackages,
   ludusavi,
   makeBinaryWrapper,
   nix-update-script,
@@ -63,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    llvmPackages.bintools
     makeBinaryWrapper
     pkg-config
   ]
@@ -88,6 +90,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env = {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
     CARGO_PROFILE_RELEASE_LTO = "thin";
+    RUSTFLAGS = "-C link-arg=-fuse-ld=lld -C link-arg=-Wl,--icf=safe -C link-arg=-Wl,-z,pack-relative-relocs";
   };
 
   nativeCheckInputs = [
