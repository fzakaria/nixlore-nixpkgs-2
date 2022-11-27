From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wapm: fix build
Date: Sun, 27 Nov 2022 19:51:37 +0000
Message-ID: <203331.patch.7f575468a634@nixpkgs.nixlore.dev>
In-Reply-To: <203331@nixpkgs.nixlore.dev>
References: <203331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203331/commits/7f575468a6346f2160852300e67c69e2162a0df2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d66b81a1c181adf7eb177b84ba7dbbd19195e76)
---
 pkgs/tools/package-management/wapm/cli/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
index b71bb166ea8b..fcb206b1a752 100644
--- a/pkgs/tools/package-management/wapm/cli/default.nix
+++ b/pkgs/tools/package-management/wapm/cli/default.nix
@@ -1,5 +1,6 @@
 { lib
 , fetchFromGitHub
+, perl
 , libiconv
 , openssl
 , rustPlatform
@@ -21,6 +22,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-dv04AXOnzizjq/qx3qy524ylQHgE4gIBgeYI+2IRTug=";
 
+  nativeBuildInputs = [ perl ];
+
   buildInputs = [ libiconv openssl ]
     ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
 
