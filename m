From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/tests/gitlab: use postgresql 13
Date: Fri, 02 Jul 2021 08:43:30 +0000
Message-ID: <128964.patch.a49cfbb63a0e@nixpkgs.nixlore.dev>
In-Reply-To: <128964@nixpkgs.nixlore.dev>
References: <128964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128964/commits/a49cfbb63a0ec017b738bb1a9a7958eb009499fb
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 21.05 still defaults to 11, we need to set this (as does every
user).
---
 nixos/tests/gitlab.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index af2ab12bf4bd..a629bf749ca9 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -63,6 +63,8 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : with lib; {
           jwsFile = pkgs.runCommand "oidcKeyBase" {} "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
         };
       };
+
+      services.postgresql.package = pkgs.postgresql_13;
     };
   };
 
