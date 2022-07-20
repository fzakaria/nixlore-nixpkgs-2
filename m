From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setserial: fix cross compilation
Date: Wed, 20 Jul 2022 16:19:48 +0000
Message-ID: <182224.patch.1f0f810fa47f@nixpkgs.nixlore.dev>
In-Reply-To: <182224@nixpkgs.nixlore.dev>
References: <182224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182224/commits/1f0f810fa47f7720fc9e77e08ce62fa444d7041e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setserial derivation uses nroff at compile time, so groff should
be in nativeBuildInputs rather than buildInputs.

(cherry picked from commit cb78371557f9f155c6ed5fc8e679e4f9df4fd497)
---
 pkgs/tools/system/setserial/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/setserial/default.nix b/pkgs/tools/system/setserial/default.nix
index da5d3b2a0d11..be4ffa3388e7 100644
--- a/pkgs/tools/system/setserial/default.nix
+++ b/pkgs/tools/system/setserial/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0jkrnn3i8gbsl48k3civjmvxyv9rbm1qjha2cf2macdc439qfi3y";
   };
 
-  buildInputs = [ groff ];
+  nativeBuildInputs = [ groff ];
 
   installFlags = [ "DESTDIR=$(out)" ];
 
