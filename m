From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides: prost-build needs protobuf
Date: Tue, 30 Aug 2022 21:55:09 +0000
Message-ID: <189026.patch.66ba8b81a56c@nixpkgs.nixlore.dev>
In-Reply-To: <189026@nixpkgs.nixlore.dev>
References: <189026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189026/commits/66ba8b81a56cd53a76c3fc4701aec014c31be1ae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index 60b0cfc31c67..dcd0bb93b234 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -35,6 +35,7 @@
 , libevdev
 , alsa-lib
 , graphene
+, protobuf
 , ...
 }:
 
@@ -202,6 +203,11 @@ in
     buildInputs = [ pango ];
   };
 
+  prost-build = attrs: {
+    nativeBuildInputs = [ protobuf ];
+    PROTOC = "${lib.getBin protobuf}/bin/protoc";
+  };
+
   pq-sys = attr: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ postgresql ];
