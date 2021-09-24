From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigtool: fix build on x86_64-darwin
Date: Fri, 24 Sep 2021 02:26:30 +0000
Message-ID: <139271.patch.a63a1c685508@nixpkgs.nixlore.dev>
In-Reply-To: <139271@nixpkgs.nixlore.dev>
References: <139271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139271/commits/a63a1c685508ac447ef22753dc2e622c79b1fffe
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/sigtool/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/darwin/sigtool/default.nix b/pkgs/os-specific/darwin/sigtool/default.nix
index 6c600097f09b..697050a2fd43 100644
--- a/pkgs/os-specific/darwin/sigtool/default.nix
+++ b/pkgs/os-specific/darwin/sigtool/default.nix
@@ -14,5 +14,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
 
+  # Sigtool needs filesystem support.
+  # We need to be able to build sigtool on x86 so we can build the cross bootstrap tools.
+  NIX_LDFLAGS = lib.optionals (stdenv.cc.isClang && lib.versionOlder stdenv.cc.version "9") [
+    "-lc++fs"
+  ];
+
   installFlags = [ "PREFIX=$(out)" ];
 }
