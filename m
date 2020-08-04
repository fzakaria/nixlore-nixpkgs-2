From: "Michael Faille" <michael@faille.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonnet-bundler: init at 20200804-ada055a
Date: Tue, 04 Aug 2020 14:22:13 +0000
Message-ID: <94662.patch.cced32bf59fb@nixpkgs.nixlore.dev>
In-Reply-To: <94662@nixpkgs.nixlore.dev>
References: <94662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94662/commits/cced32bf59fb9912cc79f0fa0c66f80983eb9f52
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jsonnet-bundler/default.nix               | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/jsonnet-bundler/default.nix

diff --git a/pkgs/development/tools/build-managers/jsonnet-bundler/default.nix b/pkgs/development/tools/build-managers/jsonnet-bundler/default.nix
new file mode 100644
index 000000000000..29fa6f32168f
--- /dev/null
+++ b/pkgs/development/tools/build-managers/jsonnet-bundler/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildGoModule, fetchgit, lib }:
+
+buildGoModule rec {
+  pname = "jsonnet-bundler";
+  version = "20200804-${stdenv.lib.strings.substring 0 7 rev}";
+  rev = "ada055a225fa6fc37b05bdbd838ed91b04727a6e";
+
+  src = fetchGit {
+    url = "https://github.com/jsonnet-bundler/jsonnet-bundler";
+    inherit rev;
+  };
+
+  deleteVendor=true;
+  vendorSha256 = "1h1d32zi1pfb7spprsacxg8ygrigswqqngrc8gsdzn1xbldphl5g";
+
+  meta = with lib; {
+    description = "A package manager for Jsonnet";
+    homepage = "https://github.com/jsonnet-bundler/jsonnet-bundler";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mikefaille ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6cd026e45b86..8fd1dcfa7c66 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12759,6 +12759,8 @@ in
 
   jsonnet = callPackage ../development/compilers/jsonnet { };
 
+  jsonnet-bundler = callPackage ../development/tools/build-managers/jsonnet-bundler { };
+
   go-jsonnet = callPackage ../development/compilers/go-jsonnet { };
 
   jsonrpc-glib = callPackage ../development/libraries/jsonrpc-glib { };
