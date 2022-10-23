From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggestions from code review
Date: Sun, 23 Oct 2022 10:35:46 +0000
Message-ID: <197350.patch.21d894ed120b@nixpkgs.nixlore.dev>
In-Reply-To: <197350@nixpkgs.nixlore.dev>
References: <197350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197350/commits/21d894ed120bb68c29a6fdab956e92038c3c47cd
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/wapm/cli/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
index 4885aca10041..24b146421c15 100644
--- a/pkgs/tools/package-management/wapm/cli/default.nix
+++ b/pkgs/tools/package-management/wapm/cli/default.nix
@@ -22,7 +22,9 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-F4BvP1yMJ06QgocD6InwkfHtJIsEkOfxuaaalksJCew=";
 
-  buildInputs = lib.optionals stdenv.isLinux [ openssl pkg-config ]
+  nativeBuildInputs = lib.optionals stdenv.isLinux [ pkg-config ]
+
+  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
     ++ lib.optionals stdenv.isDarwin [ libiconv Security SystemConfiguration ];
 
   doCheck = false;
