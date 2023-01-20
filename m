From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coeurl: fix aarch64 build
Date: Fri, 20 Jan 2023 14:30:37 +0000
Message-ID: <211776.patch.8cb19ef0f40c@nixpkgs.nixlore.dev>
In-Reply-To: <211776@nixpkgs.nixlore.dev>
References: <211776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211776/commits/8cb19ef0f40c31869e56fbc73ec2ccafa86c59cb
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/coeurl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/coeurl/default.nix b/pkgs/development/libraries/coeurl/default.nix
index 4d04abee3adc..d6e8a06c707f 100644
--- a/pkgs/development/libraries/coeurl/default.nix
+++ b/pkgs/development/libraries/coeurl/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-sN+YSddUOdnJLcnHyWdjNm1PpxCwnkwiqSvyrwUrg6w=";
   };
 
+  NIX_CFLAGS_COMPILE = lib.optional stdenv.isAarch64 "-mno-outline-atomics";
   nativeBuildInputs = [ ninja pkg-config meson ];
 
   buildInputs = [ libevent curl spdlog ];
