From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/60] haskellPackages.threadscope: unbreak
Date: Fri, 19 Mar 2021 20:30:15 +0000
Message-ID: <116965.patch.0221bcf5a477@nixpkgs.nixlore.dev>
In-Reply-To: <116965@nixpkgs.nixlore.dev>
References: <116965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116965/commits/0221bcf5a477b56fc6ff36548f1ec5065489b530
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7b1660fd73f6..3f7f32d85545 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1759,4 +1759,8 @@ self: super: {
   # https://github.com/obsidiansystems/haveibeenpwned/issues/7
   haveibeenpwned = doJailbreak super.haveibeenpwned;
 
+  # Too strict version bounds on ghc-events
+  # https://github.com/haskell/ThreadScope/issues/118
+  threadscope = doJailbreak super.threadscope;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
