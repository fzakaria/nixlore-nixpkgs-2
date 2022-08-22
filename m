From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix duplicate argument
Date: Mon, 22 Aug 2022 09:08:58 +0000
Message-ID: <187838.patch.4284ebe019dc@nixpkgs.nixlore.dev>
In-Reply-To: <187838@nixpkgs.nixlore.dev>
References: <187838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187838/commits/4284ebe019dc25c5d92329386eca1ce2090bb01b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index d4227686f94c..dc13e0f9972c 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -43,7 +43,6 @@
 , checkFeatures ? buildFeatures
 , useNextest ? false
 , depsExtraArgs ? {}
-, cargoPurityFlag ? "--frozen"
 
 # You must use "--offline" instead of "--frozen" if `Cargo.lock` is
 # valid-but-outdated, for example when adding a `[patch]` stanza to
