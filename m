From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rust/default-crate-overrides: set env for openssl-sys
Date: Thu, 15 Jun 2023 19:46:29 +0000
Message-ID: <237967.patch.b16fe159d5ff@nixpkgs.nixlore.dev>
In-Reply-To: <237967@nixpkgs.nixlore.dev>
References: <237967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237967/commits/b16fe159d5ffd1fac712365904b801237063f821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 8dd518789e8f..111875b4a6f3 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -220,6 +220,7 @@ in
   };
 
   openssl-sys = attrs: {
+    OPENSSL_NO_VENDOR = 1;
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ openssl ];
   };
