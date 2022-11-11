From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brotlicffi: split outputs
Date: Fri, 11 Nov 2022 23:42:53 +0000
Message-ID: <200779.patch.3ae58aba21d1@nixpkgs.nixlore.dev>
In-Reply-To: <200779@nixpkgs.nixlore.dev>
References: <200779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200779/commits/3ae58aba21d118edde75d441850219af3c9a3319
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package uses propagatedNativeBuildInputs, which causes build-platform
dependencies to become part of the runtime closure unless a separate "dev"
output is used.
---
 pkgs/development/python-modules/brotlicffi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
index 5e0600d343a8..b96877b879e2 100644
--- a/pkgs/development/python-modules/brotlicffi/default.nix
+++ b/pkgs/development/python-modules/brotlicffi/default.nix
@@ -30,6 +30,8 @@ buildPythonPackage rec {
     cffi
   ];
 
+  outputs = [ "out" "dev" ];
+
   preBuild = ''
     export USE_SHARED_BROTLI=1
   '';
