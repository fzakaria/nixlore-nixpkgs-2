From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.cargoSetupHook: allow all lints
Date: Wed, 12 Apr 2023 20:28:18 +0000
Message-ID: <225938.patch.da99b06298b7@nixpkgs.nixlore.dev>
In-Reply-To: <225938@nixpkgs.nixlore.dev>
References: <225938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225938/commits/da99b06298b742ddd56455ee8095d5fc948fc292
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've had multiple occurrences of packages that don't compile after a
rustc bump due to new lints. Let's stop this once and for all, by using
rustc's lint capping feature [0].

[0]: https://doc.rust-lang.org/rustc/lints/levels.html#capping-lints
---
 pkgs/build-support/rust/hooks/cargo-setup-hook.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 693c0b08759e..3c77fca94e96 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -36,6 +36,11 @@ cargoSetupPostUnpackHook() {
     @cargoConfig@
 EOF
 
+    # This ignores any and all lints during compilation. Package authors may have opted in to strict lint
+    # levels, and/or a future version of Rust may introduce a deny-by-default lint, requiring patches to
+    # all affected packages.
+    export RUSTFLAGS="$RUSTFLAGS --cap-lints allow"
+
     echo "Finished cargoSetupPostUnpackHook"
 }
 
