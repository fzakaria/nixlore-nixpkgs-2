From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trillian: init at 1.3.11
Date: Tue, 12 Jan 2021 12:22:39 +0000
Message-ID: <109110.patch.7412b9f06566@nixpkgs.nixlore.dev>
In-Reply-To: <109110@nixpkgs.nixlore.dev>
References: <109110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109110/commits/7412b9f065665a2e84bd6a9aaccf3378bc36e28b
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/trillian/default.nix | 43 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/misc/trillian/default.nix

diff --git a/pkgs/tools/misc/trillian/default.nix b/pkgs/tools/misc/trillian/default.nix
new file mode 100644
index 000000000000..07b4d8349787
--- /dev/null
+++ b/pkgs/tools/misc/trillian/default.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, lib
+, buildGoModule
+, fetchFromGitHub
+}:
+let
+  pname = "trillian";
+  version = "1.3.11";
+
+in
+buildGoModule {
+  inherit pname version;
+  vendorSha256 = "0zxp1gjzcc3z6vkpc2bchbs1shwm1b28ks0jh4gf6zxpp4361j4l";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1lh19wba90y91l5jj8ilzjqxgmqqqdvyn7pzrwvmzv7iiy18wcmh";
+  };
+
+  # Remove tests that require networking
+  postPatch = ''
+    rm cmd/get_tree_public_key/main_test.go
+  '';
+
+  subPackages = [
+    "cmd/trillian_log_server"
+    "cmd/trillian_log_signer"
+    "cmd/trillian_map_server"
+    "cmd/createtree"
+    "cmd/deletetree"
+    "cmd/get_tree_public_key"
+    "cmd/updatetree"
+  ];
+
+  meta = {
+    homepage = "https://github.com/google/trillian";
+    description = "A transparent, highly scalable and cryptographically verifiable data store.";
+    license = [ lib.licenses.asl20 ];
+    maintainers = [ lib.maintainers.adisbladis ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eab5ce66db05..f4abc34bb371 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16660,6 +16660,8 @@ in
 
   tremor = callPackage ../development/libraries/tremor { };
 
+  trillian = callPackage ../tools/misc/trillian { };
+
   twolame = callPackage ../development/libraries/twolame { };
 
   udns = callPackage ../development/libraries/udns { };
