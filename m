From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fixup! stuff
Date: Fri, 14 Apr 2023 12:33:19 +0000
Message-ID: <226145.patch.f6572862d54c@nixpkgs.nixlore.dev>
In-Reply-To: <226145@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145/commits/f6572862d54c352767c5fac547a1d8813773b57a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index a10dcde49b99..aabc818f01bf 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
 
   buildInputs = buildInputs
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]
-    ++ lib.optionals (stdenv.hostPlatform.isMinGW && stdenv.hostPlatform.libc != null) [ windows.pthreads ]; # TODO: gate for UEFI correctly
+    ++ lib.optionals (stdenv.hostPlatform.isMinGW && !stdenv.hostPlatform.isUefi) [ windows.pthreads ];
 
   patches = cargoPatches ++ patches;
 
