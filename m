From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apr: remove no longer required darwin patch
Date: Wed, 24 Aug 2022 04:07:12 +0000
Message-ID: <188116.patch.16db6bc7e4e4@nixpkgs.nixlore.dev>
In-Reply-To: <188116@nixpkgs.nixlore.dev>
References: <188116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188116/commits/16db6bc7e4e49ddc03b2b2c10ac1830c5be12f28
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/apr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/apr/default.nix b/pkgs/development/libraries/apr/default.nix
index 7c565c834a69..536c8a5613a9 100644
--- a/pkgs/development/libraries/apr/default.nix
+++ b/pkgs/development/libraries/apr/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
       name = "cross-assume-dev-zero-mmappable.patch";
       sha256 = "sha256-rsouJp1o7p0d+AJ5KvyhUU79vAJOcVHEuwSEKaCEGa8=";
     })
-  ] ++ lib.optionals stdenv.isDarwin [ ./is-this-a-compiler-bug.patch ];
+  ];
 
   # This test needs the net
   postPatch = ''
