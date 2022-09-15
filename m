From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dufs: init at 0.30.0
Date: Thu, 15 Sep 2022 15:50:33 +0000
Message-ID: <191347.patch.664cfba168b9@nixpkgs.nixlore.dev>
In-Reply-To: <191347@nixpkgs.nixlore.dev>
References: <191347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191347/commits/664cfba168b9c0f4205f82dcf45ef0fd6f547f84
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/dufs/default.nix | 32 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  4 ++++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/servers/http/dufs/default.nix

diff --git a/pkgs/servers/http/dufs/default.nix b/pkgs/servers/http/dufs/default.nix
new file mode 100644
index 000000000000..c89ccb8c7b13
--- /dev/null
+++ b/pkgs/servers/http/dufs/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, lib, fetchFromGitHub, rustPlatform, Security, openssl, pkg-config }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dufs";
+  version = "0.30.0";
+
+  src = fetchFromGitHub {
+    owner = "sigoden";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-UJ93yUJqxkP+PyUrhKkjV90vr55MemC1zRbzh/gFqPU=";
+  };
+
+  cargoSha256 = "sha256-dyn0wj11MC9NYwULsR6ytYUl+8wsRkVLBIwcgM5mMNQ=";
+
+  nativeBuildInputs = lib.optionals stdenv.isLinux [
+    pkg-config
+  ];
+
+  buildInputs = lib.optionals stdenv.isLinux [
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    Security
+  ];
+
+  meta = with lib; {
+    description = "A file server that supports static serving, uploading, searching, accessing control, webdav";
+    homepage = "https://github.com/sigoden/dufs";
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = [ maintainers.holymonson ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbcaac916526..f5a0f777f42a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -446,6 +446,10 @@ with pkgs;
 
   dsq = callPackage ../tools/misc/dsq { };
 
+  dufs = callPackage ../servers/http/dufs {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
   each = callPackage ../tools/text/each { };
 
   eclipse-mat = callPackage ../development/tools/eclipse-mat { };
