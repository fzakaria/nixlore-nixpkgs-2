From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides.nix: prost-build needs protobuf
Date: Wed, 05 Apr 2023 22:48:04 +0000
Message-ID: <224892.patch.476fde08afe6@nixpkgs.nixlore.dev>
In-Reply-To: <224892@nixpkgs.nixlore.dev>
References: <224892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224892/commits/476fde08afe6fe0541d35b0a564200079209bf03
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 60b0cfc31c67..441c6dfaf9c3 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -35,6 +35,7 @@
 , libevdev
 , alsa-lib
 , graphene
+, protobuf
 , ...
 }:
 
@@ -207,6 +208,10 @@ in
     buildInputs = [ postgresql ];
   };
 
+  prost-build = attr: {
+    nativeBuildInputs = [ protobuf ];
+  };
+
   rdkafka-sys = attr: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ rdkafka ];
