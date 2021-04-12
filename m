From: "kaiserkarel" <k.l.kubat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] add grpc-web tool
Date: Mon, 12 Apr 2021 11:29:00 +0000
Message-ID: <119220.patch.9e0a34e7f755@nixpkgs.nixlore.dev>
In-Reply-To: <119220@nixpkgs.nixlore.dev>
References: <119220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119220/commits/9e0a34e7f75582d48c89c8b1a9213e9961c0e0fe
X-GitHub-Login: KaiserKarel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../tools/misc/bufbuild/buf/default.nix       | 34 +++++++++++++++++++
 .../tools/protoc-gen-grpc-web/default.nix     | 33 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/tools/misc/bufbuild/buf/default.nix
 create mode 100644 pkgs/development/tools/protoc-gen-grpc-web/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6190de79b7af..58001b57b47d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4942,6 +4942,12 @@
     githubId = 6544084;
     name = "Kai Harries";
   };
+  kaiserkarel = {
+      email = "k.l.kubat@gmail.com";
+      github = "kaiserkarel";
+      githubId = 28512997;
+      name = "Karel Kubat";
+    };
   kalbasit = {
     email = "wael.nasreddine@gmail.com";
     github = "kalbasit";
diff --git a/pkgs/development/tools/misc/bufbuild/buf/default.nix b/pkgs/development/tools/misc/bufbuild/buf/default.nix
new file mode 100644
index 000000000000..d0ee16e07ac8
--- /dev/null
+++ b/pkgs/development/tools/misc/bufbuild/buf/default.nix
@@ -0,0 +1,34 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "buf";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "bufbuild";
+    repo = "buf";
+    rev = "v${version}";
+    sha256 = "120ncdhlgnyizgfza9zb6ky0sray0iwv9l840b6ffnynqnz1qmbz";
+  };
+
+  goPackagePath = "github.com/bufbuild/buf/cmd/buf";
+
+  meta = with lib; {
+    description = "Commandline app to manage .proto files";
+    longDescription = ''
+      The Buf CLI incorporates the following components to help you create consistent Protobuf APIs, 
+      such as A linter that enforces good API design choices and structure, a breaking change detector 
+      that enforces compatibility at the source code or wire level, agenerator that invokes your 
+      protoc plugins based on a configurable template. A protoc replacement that uses Buf's 
+      newly-developed high performance Protobuf compiler and a configurable file builder that 
+      produces Images, our extension of FileDescriptorSets.
+    '';
+
+    license = licenses.apache2;
+    homepage = "https://github.com/bufbuild/buf";
+    maintainers = with maintainers; [ kaiserkarel ];
+    platforms = with platforms; unix;
+  };
+}
+
+
diff --git a/pkgs/development/tools/protoc-gen-grpc-web/default.nix b/pkgs/development/tools/protoc-gen-grpc-web/default.nix
new file mode 100644
index 000000000000..8554f46bdbdd
--- /dev/null
+++ b/pkgs/development/tools/protoc-gen-grpc-web/default.nix
@@ -0,0 +1,33 @@
+{lib,  stdenv, fetchgit, pkgs }:
+
+stdenv.mkDerivation rec {
+
+  name = "protoc-gen-grpc-web";
+
+  src = fetchgit {
+    url = "https://github.com/grpc/grpc-web";
+    rev = "35c16a9e4e113b65966e159dc879bc452c00526c";
+    sha256 = "161f0p3i143qyg52mp4g8man8f4xd0bdn4kr5r50lgcjqgklvi8a";
+  };
+
+  doCheck = true;
+  buildInputs = with pkgs; [ protobuf ];
+  
+  buildPhase = ''
+    make plugin
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cd javascript/net/grpc/web && install protoc-gen-grpc-web $out/bin
+  '';
+  
+
+  meta = with lib; {
+    description = "A javascript code generator for gRPC Web";
+    homepage = "https://github.com/grpc/grpc-web";
+    maintainers = with lib.maintainers; [ kaiserkarel ];
+    license = licenses.asl20;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f395b81856f..a03b195a8a1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10656,6 +10656,8 @@ in
 
   openjfx15 = callPackage ../development/compilers/openjdk/openjfx/15.nix { };
 
+  protoc-gen-grpc-web = callPackage ../development/tools/protoc-gen-grpc-web { };
+
   openjdk8-bootstrap =
     if adoptopenjdk-hotspot-bin-8.meta.available then
       adoptopenjdk-hotspot-bin-8
