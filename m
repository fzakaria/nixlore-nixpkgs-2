From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/60] haskellPackages.co-log: unbreak
Date: Fri, 19 Mar 2021 20:29:35 +0000
Message-ID: <116965.patch.bbf13dd11130@nixpkgs.nixlore.dev>
In-Reply-To: <116965@nixpkgs.nixlore.dev>
References: <116965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116965/commits/bbf13dd11130901e81e0fff043243b938ee000eb
X-GitHub-Login: peti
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
