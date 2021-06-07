From: "Nicolas Benes" <nb.linux@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cppzmq: align drafts CMake flag with zeromq
Date: Mon, 07 Jun 2021 09:48:57 +0000
Message-ID: <126053.patch.d67e121f91cb@nixpkgs.nixlore.dev>
In-Reply-To: <126053@nixpkgs.nixlore.dev>
References: <126053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126053/commits/d67e121f91cb4ab6758741fbb609ecbe753d4d3b
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `zeromq` pkg has an `enableDrafts` attribute which sets the CMake
flag `ENABLE_DRAFTS=ON`. This makes library functions under development
visible. This change aligns `cppzmq` to enable draft functions when they
are enabled in `zeromq`.
---
 pkgs/development/libraries/cppzmq/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/cppzmq/default.nix b/pkgs/development/libraries/cppzmq/default.nix
index 9237c3bd3071..3b68ff6e9b74 100644
--- a/pkgs/development/libraries/cppzmq/default.nix
+++ b/pkgs/development/libraries/cppzmq/default.nix
@@ -18,7 +18,9 @@ stdenv.mkDerivation rec {
     # Tests try to download googletest at compile time; there is no option
     # to use a system one and no simple way to download it beforehand.
     "-DCPPZMQ_BUILD_TESTS=OFF"
-  ];
+  ]
+  # enable drafts if zeromq has them
+  ++ builtins.filter (a: a == "-DENABLE_DRAFTS=ON") zeromq.cmakeFlags;
 
   meta = with lib; {
     homepage = "https://github.com/zeromq/cppzmq";
