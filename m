From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s2n-tls: disable post-quantum cryptography on mips64
Date: Mon, 21 Feb 2022 05:24:07 +0000
Message-ID: <161163.patch.b39cab9f7b9c@nixpkgs.nixlore.dev>
In-Reply-To: <161163@nixpkgs.nixlore.dev>
References: <161163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161163/commits/b39cab9f7b9cb9f19fc28971bdd0c7d8a09476ac
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

S2N_NO_PQ is not supported on mips64. This patch disables it on that
platform. This is needed because s2n-tls is used by aws, which is used
by nix, which is used by nixpkgs. This patch is needed in order to
complete the bootstrap.
---
 pkgs/development/libraries/s2n-tls/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
index c22ff6c37309..13634e0fd0ee 100644
--- a/pkgs/development/libraries/s2n-tls/default.nix
+++ b/pkgs/development/libraries/s2n-tls/default.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
     "-DBUILD_SHARED_LIBS=ON"
     "-DCMAKE_SKIP_BUILD_RPATH=OFF"
     "-DUNSAFE_TREAT_WARNINGS_AS_ERRORS=OFF" # disable -Werror
+  ] ++ lib.optionals stdenv.hostPlatform.isMips64 [
+    "-DS2N_NO_PQ=ON"
   ];
 
   propagatedBuildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
