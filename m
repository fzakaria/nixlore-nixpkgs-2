From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] haskellPackages.proto-lens: unbreak
Date: Sat, 12 Jun 2021 17:50:01 +0000
Message-ID: <126693.patch.1c3b2aa37bc2@nixpkgs.nixlore.dev>
In-Reply-To: <126693@nixpkgs.nixlore.dev>
References: <126693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126693/commits/1c3b2aa37bc27929d3f1f0c0ab9a4f7c6eefce5d
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e04da5d90b08..118c432ff58d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1961,4 +1961,8 @@ EOT
   composite-base = doJailbreak super.composite-base;
   composite-aeson = doJailbreak super.composite-aeson;
 
+  # Too strict bounds on profunctors
+  # https://github.com/google/proto-lens/issues/413
+  proto-lens = doJailbreak super.proto-lens;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
