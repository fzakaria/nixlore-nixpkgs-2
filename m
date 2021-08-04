From: "lukasepple" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/39] haskellPackages.c2hsc: fix build on darwin
Date: Wed, 04 Aug 2021 10:39:57 +0000
Message-ID: <132647.patch.6978384f2147@nixpkgs.nixlore.dev>
In-Reply-To: <132647@nixpkgs.nixlore.dev>
References: <132647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132647/commits/6978384f2147727bc50d6a656e445b45a4a6c0a0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-darwin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index bc5e6fa8b9f2..754f036b29d2 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -247,4 +247,7 @@ self: super: {
   # https://github.com/acid-state/acid-state/issues/133
   acid-state = dontCheck super.acid-state;
 
+  # Otherwise impure gcc is used, which is Apple's weird wrapper
+  c2hsc = addTestToolDepends super.c2hsc [ pkgs.gcc ];
+
 }
