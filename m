From: "Dave Syer" <david_syer@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryen: add patch from upstream for newer nodejs
Date: Wed, 24 Aug 2022 11:29:08 +0000
Message-ID: <188162.patch.d2ffb555115a@nixpkgs.nixlore.dev>
In-Reply-To: <188162@nixpkgs.nixlore.dev>
References: <188162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188162/commits/d2ffb555115a3443c3c5444bcb64f875f6f2e973
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/binaryen/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 6aeaeac8a1ea..96483df724c7 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/WebAssembly/binaryen/commit/93b8849d9f98ef7ed812938ff0b3219819c2be77.patch";
       sha256 = "sha256-Duan/B9A+occ5Lj2SbRX793xIfhzHbdYPI5PyTNCZoU=";
     })
+    # https://github.com/WebAssembly/binaryen/pull/4913
+    (fetchpatch {
+      url = "https://github.com/WebAssembly/binaryen/commit/b70fe755aa4c90727edfd91dc0a9a51febf0239d.patch";
+      sha256 = "sha256-kjPLbdiMVQepSJ7J1gK6dRSMI/2SsH39k7W5AMOIrkM=";
+    })
   ];
 
   nativeBuildInputs = [ cmake python3 ];
