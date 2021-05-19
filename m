From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/73] haskellPackages.parallel-io: jailbreak
Date: Wed, 19 May 2021 12:43:15 +0000
Message-ID: <123682.patch.81cfe88222ff@nixpkgs.nixlore.dev>
In-Reply-To: <123682@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682/commits/81cfe88222ffbc20b01b7573dab533172b17e5c8
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

too strict bound on random
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index dcc59f3f4510..0b451dd98432 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1947,4 +1947,8 @@ EOT
   # https://github.com/haskell-hvr/missingh/issues/56
   MissingH = doJailbreak super.MissingH;
 
+  # Too strict bound on random
+  # https://github.com/batterseapower/parallel-io/issues/14
+  parallel-io = doJailbreak super.parallel-io;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
