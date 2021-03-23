From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.co-log: unbreak
Date: Tue, 23 Mar 2021 10:30:35 +0000
Message-ID: <117339.patch.3948081c719b@nixpkgs.nixlore.dev>
In-Reply-To: <117339@nixpkgs.nixlore.dev>
References: <117339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117339/commits/3948081c719bc6a46263a2a8f1f2fea35a2de406
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c50f91833430..de9be8605950 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1679,4 +1679,8 @@ self: super: {
   # https://github.com/noinia/hgeometry/issues/132
   hgeometry-combinatorial = dontCheck super.hgeometry-combinatorial;
 
+  # Too strict version bounds on ansi-terminal
+  # https://github.com/kowainik/co-log/pull/218
+  co-log = doJailbreak super.co-log;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
