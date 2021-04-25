From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf-go: init at 1.26.0
Date: Sun, 25 Apr 2021 12:25:01 +0000
Message-ID: <120593.patch.c9e6a60a04d6@nixpkgs.nixlore.dev>
In-Reply-To: <120593@nixpkgs.nixlore.dev>
References: <120593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120593/commits/c9e6a60a04d6a6d05e7b25faaeda242183a50def
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the designated replacement of go-protobuf
---
 .../development/tools/go-protobuf/default.nix | 18 +++++++++++----
 .../development/tools/protobuf-go/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 38 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/tools/protobuf-go/default.nix

diff --git a/pkgs/development/tools/go-protobuf/default.nix b/pkgs/development/tools/go-protobuf/default.nix
index b463ecd5dee8..9cc9160f0e57 100644
--- a/pkgs/development/tools/go-protobuf/default.nix
+++ b/pkgs/development/tools/go-protobuf/default.nix
@@ -16,10 +16,18 @@ buildGoModule rec {
   doCheck = false;
 
   meta = with lib; {
-    homepage    = "https://github.com/golang/protobuf";
-    description = " Go bindings for protocol buffer";
-    maintainers = with maintainers; [ lewo ];
-    license     = licenses.bsd3;
-    platforms   = platforms.unix;
+    homepage        = "https://github.com/golang/protobuf";
+    description     = "Go support for Protocol Buffers";
+    longDescription = ''
+      This module (`github.com/golang/protobuf`) contains Go bindings for protocol buffers.
+
+      It has been superseded by the `google.golang.org/protobuf` module,
+      which contains an updated and simplified API, support for protobuf reflection,
+      and many other improvements.
+      We recommend that new code use the `google.golang.org/protobuf` module.
+    '';
+    maintainers     = with maintainers; [ lewo ];
+    license         = licenses.bsd3;
+    platforms       = platforms.unix;
   };
 }
diff --git a/pkgs/development/tools/protobuf-go/default.nix b/pkgs/development/tools/protobuf-go/default.nix
new file mode 100644
index 000000000000..56a516025887
--- /dev/null
+++ b/pkgs/development/tools/protobuf-go/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "protobuf-go";
+  version = "1.26.0";
+
+  src = fetchFromGitHub {
+    owner = "protocolbuffers";
+    repo = "protobuf-go";
+    rev = "v${version}";
+    sha256 = "sha256:0xq6phaps6d0vcv13ga59gzj4306l0ki9kikhmb52h6pq0iwfqlz";
+  };
+
+  vendorSha256 = "sha256:0rhgx3zkxp9gg4q7vck6x0ps5fp67lc0swbrgbpsghhribi2bgy9";
+
+  meta = with lib; {
+    homepage    = "https://developers.google.com/protocol-buffers";
+    description = "Go support for Protocol Buffers";
+    maintainers = with maintainers; [ raboof ];
+    license     = licenses.bsd3;
+    platforms   = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69c974932196..e55e72129eef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17025,6 +17025,8 @@ in
 
   protobufc = callPackage ../development/libraries/protobufc/1.3.nix { };
 
+  protobuf-go = callPackage ../development/tools/protobuf-go { };
+
   protolock = callPackage ../development/libraries/protolock { };
 
   protozero = callPackage ../development/libraries/protozero { };
