From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] protoc-gen-grpc-java: init at 1.53.0
Date: Fri, 11 Nov 2022 20:38:56 +0000
Message-ID: <200756.patch.b4de066228e2@nixpkgs.nixlore.dev>
In-Reply-To: <200756@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756/commits/b4de066228e23bafa04370143c26771c9d0a02b6
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/protoc-gen-grpc-java/Makefile       | 44 +++++++++++++++++++
 .../tools/protoc-gen-grpc-java/default.nix    | 40 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/tools/protoc-gen-grpc-java/Makefile
 create mode 100644 pkgs/development/tools/protoc-gen-grpc-java/default.nix

diff --git a/pkgs/development/tools/protoc-gen-grpc-java/Makefile b/pkgs/development/tools/protoc-gen-grpc-java/Makefile
new file mode 100644
index 000000000000..83f3a6cb2926
--- /dev/null
+++ b/pkgs/development/tools/protoc-gen-grpc-java/Makefile
@@ -0,0 +1,44 @@
+# Adapted from https://github.com/grpc/grpc-web/blob/master/javascript/net/grpc/web/generator/Makefile
+#
+# Copyright 2018 Google LLC
+#
+# Licensed under the Apache License, Version 2.0 (the "License");
+# you may not use this file except in compliance with the License.
+# You may obtain a copy of the License at
+#
+#     https://www.apache.org/licenses/LICENSE-2.0
+#
+# Unless required by applicable law or agreed to in writing, software
+# distributed under the License is distributed on an "AS IS" BASIS,
+# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
+# See the License for the specific language governing permissions and
+# limitations under the License.
+
+CXX ?= g++
+CPPFLAGS += -pthread
+CXXFLAGS += -std=c++11
+LDFLAGS += -lprotoc -lprotobuf -lpthread -ldl
+PREFIX ?= /usr/local
+MIN_MACOS_VERSION := 10.7 # Supports OS X Lion
+STATIC ?= yes
+
+UNAME_S := $(shell uname -s)
+ifeq ($(UNAME_S),Darwin)
+  CXXFLAGS += -stdlib=libc++ -mmacosx-version-min=$(MIN_MACOS_VERSION)
+else ifeq ($(UNAME_S),Linux)
+  ifeq ($(STATIC),yes)
+    LDFLAGS += -static
+  endif
+endif
+
+all: protoc-gen-grpc-java
+
+protoc-gen-grpc-java: java_plugin.o java_generator.o
+	$(CXX) $^ $(LDFLAGS) -o $@
+
+install: protoc-gen-grpc-java
+	mkdir -p $(PREFIX)/bin
+	install protoc-gen-grpc-java $(PREFIX)/bin/protoc-gen-grpc-java
+
+clean:
+	rm -f *.o protoc-gen-grpc-java
diff --git a/pkgs/development/tools/protoc-gen-grpc-java/default.nix b/pkgs/development/tools/protoc-gen-grpc-java/default.nix
new file mode 100644
index 000000000000..579a32ed64fd
--- /dev/null
+++ b/pkgs/development/tools/protoc-gen-grpc-java/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, protobuf
+}:
+
+stdenv.mkDerivation rec {
+  pname = "protoc-gen-grpc-java";
+  version = "1.53.0";
+
+  src = fetchFromGitHub {
+    owner = "grpc";
+    repo = "grpc-java";
+    rev = "v${version}";
+    hash = "sha256-AenN9gQa/ppwRZfl8cXAmmVYy2IhIz6MemA1MJmrge0=";
+  };
+
+  sourceRoot = "source/compiler/src/java_plugin/cpp";
+
+  postPatch = ''
+    cp ${./Makefile} Makefile
+  '';
+
+  strictDeps = true;
+
+  buildInputs = [ protobuf ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "STATIC=no"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/grpc/grpc-java";
+    description = "The Java gRPC implementation. HTTP/2 based RPC";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ners ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c63da5fce022..a72b5cad5ccd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -621,6 +621,8 @@ with pkgs;
 
   protoc-gen-grpc-web = callPackage ../development/tools/protoc-gen-grpc-web { };
 
+  protoc-gen-grpc-java = callPackage ../development/tools/protoc-gen-grpc-java { };
+
   protoc-gen-connect-go = callPackage ../development/tools/protoc-gen-connect-go { };
 
   protoc-gen-rust = callPackage ../development/tools/protoc-gen-rust { };
