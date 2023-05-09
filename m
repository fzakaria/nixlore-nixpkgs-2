From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: disable auditing if it's broken
Date: Tue, 09 May 2023 20:59:19 +0000
Message-ID: <230956.patch.9dc9216b85f8@nixpkgs.nixlore.dev>
In-Reply-To: <230956@nixpkgs.nixlore.dev>
References: <230956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230956/commits/9dc9216b85f8a2a1ce0080109a30cd56d544343b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also: ad3a5326580 ("rust/cargo.nix: disable audit if audit.meta.broken")

Fixes cross eval of clippy.
---
 pkgs/build-support/rust/build-rust-package/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 73a3f12b20c8..aa620132c1af 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -45,7 +45,7 @@
 , buildFeatures ? [ ]
 , checkFeatures ? buildFeatures
 , useNextest ? false
-, auditable ? true
+, auditable ? !cargo-auditable.meta.broken
 
 , depsExtraArgs ? {}
 
