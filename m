From: "Ian Duncan" <ian@iankduncan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] honeymarker: init at 0.2.1
Date: Fri, 07 Jan 2022 16:26:08 +0000
Message-ID: <153864.patch.a7e766f12106@nixpkgs.nixlore.dev>
In-Reply-To: <153864@nixpkgs.nixlore.dev>
References: <153864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153864/commits/a7e766f12106c905b50bb491af24131292030c55
X-GitHub-Login: iand675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tracing/honeycomb/honeymarker/default.nix | 21 +++++++++++++++++++
 .../honeycomb/honeymarker/versions.nix        |  6 ++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 29 insertions(+)
 create mode 100644 pkgs/servers/tracing/honeycomb/honeymarker/default.nix
 create mode 100644 pkgs/servers/tracing/honeycomb/honeymarker/versions.nix

diff --git a/pkgs/servers/tracing/honeycomb/honeymarker/default.nix b/pkgs/servers/tracing/honeycomb/honeymarker/default.nix
new file mode 100644
index 000000000000..ab059b518e74
--- /dev/null
+++ b/pkgs/servers/tracing/honeycomb/honeymarker/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildGoModule, fetchurl }:
+import ./versions.nix ({version, sha256}:
+  buildGoModule {
+  pname = "honeymarker";
+  inherit version;
+  vendorSha256 = "sha256-ZuDobjC/nizZ7G0o/zVTQmDfDjcdBhfPcmkhgwFc7VU=";
+
+  src = fetchurl {
+    url = "https://github.com/honeycombio/honeymarker/archive/refs/tags/v${version}.tar.gz";
+    inherit sha256;
+  };
+  inherit (buildGoModule.go) GOOS GOARCH;
+
+  meta = with lib; {
+    description = "provides a simple CRUD interface for dealing with per-dataset markers on honeycomb.io";
+    homepage = "https://honeycomb.io/";
+    license = licenses.asl20;
+    maintainers = [ maintainers.iand675 ];
+  };
+})
+
diff --git a/pkgs/servers/tracing/honeycomb/honeymarker/versions.nix b/pkgs/servers/tracing/honeycomb/honeymarker/versions.nix
new file mode 100644
index 000000000000..c7fde50e15d0
--- /dev/null
+++ b/pkgs/servers/tracing/honeycomb/honeymarker/versions.nix
@@ -0,0 +1,6 @@
+generic: {
+  v0_2_1 = generic {
+    version = "0.2.1";
+    sha256 = "0gp427bsc1y7k6j1sqgl8r3kng5b0qhmqd4bpfb9139ivmp2sykk";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8eb971f7101..4a27f45dfafa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34233,5 +34233,7 @@ with pkgs;
 
   zthrottle = callPackage ../tools/misc/zthrottle { };
 
+  honeymarker = callPackage ../servers/tracing/honeycomb/honeymarker { };
+
   honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
 }
