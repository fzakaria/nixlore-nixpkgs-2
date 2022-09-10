From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides.nix: add cairo-sys-rs
Date: Sat, 10 Sep 2022 01:58:27 +0000
Message-ID: <190602.patch.4ceec72751fd@nixpkgs.nixlore.dev>
In-Reply-To: <190602@nixpkgs.nixlore.dev>
References: <190602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190602/commits/4ceec72751fdab4cbfbf407e4b4500dd388232d6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index f6383af44e82..4d02fd2c05fb 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -39,6 +39,11 @@ in
     buildInputs = [ cairo ];
   };
 
+  cairo-sys-rs = attrs: {
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ cairo ];
+  };
+
   capnp-rpc = attrs: {
     nativeBuildInputs = [ capnproto ];
   };
