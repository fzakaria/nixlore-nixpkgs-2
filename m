From: "kaiserkarel" <k.l.kubat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] remove bufbuild
Date: Mon, 12 Apr 2021 11:29:04 +0000
Message-ID: <119220.patch.74fcd00521a6@nixpkgs.nixlore.dev>
In-Reply-To: <119220@nixpkgs.nixlore.dev>
References: <119220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119220/commits/74fcd00521a6ed93f6fe630c5234963ac8d2bd7d
X-GitHub-Login: KaiserKarel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/bufbuild/buf/default.nix       | 34 -------------------
 1 file changed, 34 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/bufbuild/buf/default.nix

diff --git a/pkgs/development/tools/misc/bufbuild/buf/default.nix b/pkgs/development/tools/misc/bufbuild/buf/default.nix
deleted file mode 100644
index d0ee16e07ac8..000000000000
--- a/pkgs/development/tools/misc/bufbuild/buf/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ buildGoModule, fetchFromGitHub, lib }:
-
-buildGoModule rec {
-  pname = "buf";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "bufbuild";
-    repo = "buf";
-    rev = "v${version}";
-    sha256 = "120ncdhlgnyizgfza9zb6ky0sray0iwv9l840b6ffnynqnz1qmbz";
-  };
-
-  goPackagePath = "github.com/bufbuild/buf/cmd/buf";
-
-  meta = with lib; {
-    description = "Commandline app to manage .proto files";
-    longDescription = ''
-      The Buf CLI incorporates the following components to help you create consistent Protobuf APIs, 
-      such as A linter that enforces good API design choices and structure, a breaking change detector 
-      that enforces compatibility at the source code or wire level, agenerator that invokes your 
-      protoc plugins based on a configurable template. A protoc replacement that uses Buf's 
-      newly-developed high performance Protobuf compiler and a configurable file builder that 
-      produces Images, our extension of FileDescriptorSets.
-    '';
-
-    license = licenses.apache2;
-    homepage = "https://github.com/bufbuild/buf";
-    maintainers = with maintainers; [ kaiserkarel ];
-    platforms = with platforms; unix;
-  };
-}
-
-
