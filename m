From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opae: mark broken
Date: Wed, 21 Jun 2023 06:42:52 +0000
Message-ID: <238895.patch.278c76aa9951@nixpkgs.nixlore.dev>
In-Reply-To: <238895@nixpkgs.nixlore.dev>
References: <238895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238895/commits/278c76aa995189115ade4fb904f33b92e75e0fb3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opae` fails to build for more than 2 years: https://hydra.nixos.org/build/224611417
---
 pkgs/development/libraries/opae/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/opae/default.nix b/pkgs/development/libraries/opae/default.nix
index 975e005530e7..339edf234f53 100644
--- a/pkgs/development/libraries/opae/default.nix
+++ b/pkgs/development/libraries/opae/default.nix
@@ -45,5 +45,7 @@ stdenv.mkDerivation rec {
     license     = licenses.bsd3;
     platforms   = [ "x86_64-linux" ];
     maintainers = with maintainers; [ thoughtpolice ];
+    # Needs a major update, not compatible with gcc-11.
+    broken = true;
   };
 }
