From: "Massimo Redaelli" <massimo@typish.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gurk: init at 0.2.3
Date: Thu, 27 Jan 2022 20:59:58 +0000
Message-ID: <157054.patch.c58c140144ef@nixpkgs.nixlore.dev>
In-Reply-To: <157054@nixpkgs.nixlore.dev>
References: <157054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157054/commits/c58c140144ef16959865d9f467d10c95ced58824
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/gurk/default.nix       | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/gurk/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/gurk/default.nix b/pkgs/applications/networking/instant-messengers/gurk/default.nix
new file mode 100644
index 000000000000..d8839ddc945a
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/gurk/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv
+, fetchFromGitHub
+, rustPlatform
+, protobuf
+, pkg-config
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gurk";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "boxdot";
+    repo = "${pname}-rs";
+    rev = "v${version}";
+    sha256 = "1bhiqhwzrvc0bw4l1mhfq78aq7y4288yy9scp5s8w19wsfwkjjij";
+  };
+
+  cargoSha256 = "07ccd61crx2fnh4bh78z6cqmsh2hbgz36scyhwipz7hg2aqbis8b";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  preBuild = ''
+  export PROTOC=${protobuf}/bin/protoc
+  export PROTOC_INCLUDE="${protobuf}/include";
+  '';
+
+  buildInputs = [ protobuf ];
+
+  meta = with lib; {
+    description = "Signal Messenger client for terminal";
+    homepage = "https://github.com/boxdot/gurk-rs";
+    license = with licenses; [ agpl3 ];
+    maintainers = with maintainers; [ mredaelli ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31946e922093..b23caf86ca94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32965,6 +32965,8 @@ with pkgs;
 
   gummi = callPackage ../applications/misc/gummi { };
 
+  gurk = callPackage ../applications/networking/instant-messengers/gurk { };
+
   gxemul = callPackage ../misc/emulators/gxemul { };
 
   hatari = callPackage ../misc/emulators/hatari { };
