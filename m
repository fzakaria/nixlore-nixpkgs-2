From: "Luka Blaskovic" <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust/default-crate-overrides: fix libssh2-sys
Date: Wed, 21 Jun 2023 05:57:47 +0000
Message-ID: <238893.patch.88891636bfa4@nixpkgs.nixlore.dev>
In-Reply-To: <238893@nixpkgs.nixlore.dev>
References: <238893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238893/commits/88891636bfa4d8c75d8389b3e858f652e85d4dc1
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index e4db2c8a0573..7c4a729ee15c 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -178,6 +178,7 @@ in
   };
 
   libssh2-sys = attrs: {
+    LIBSSH2_SYS_USE_PKG_CONFIG = true;
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ openssl zlib libssh2 ];
   };
