From: "lukasepple" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/39] haskellPackages.acid-state: disable tests on darwin
Date: Wed, 04 Aug 2021 10:39:55 +0000
Message-ID: <132647.patch.cecc6ad4d5b9@nixpkgs.nixlore.dev>
In-Reply-To: <132647@nixpkgs.nixlore.dev>
References: <132647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132647/commits/cecc6ad4d5b9f7ccb59060b8b2d4321bab88b85d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let upstream deal with the resource exhaustion issue, probably the stress
test is a bit too optimistic for darwin's fd limits or whatever.
---
 pkgs/development/haskell-modules/configuration-darwin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 7ecc15fce717..bc5e6fa8b9f2 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -244,4 +244,7 @@ self: super: {
   # https://github.com/typeclasses/dsv/issues/1
   dsv = dontCheck super.dsv;
 
+  # https://github.com/acid-state/acid-state/issues/133
+  acid-state = dontCheck super.acid-state;
+
 }
