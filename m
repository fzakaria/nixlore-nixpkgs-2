From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] haskellPackages.tdlib: Fix system dependencies
Date: Tue, 02 Jun 2020 10:02:03 +0000
Message-ID: <89350.patch.2fc705b42f56@nixpkgs.nixlore.dev>
In-Reply-To: <89350@nixpkgs.nixlore.dev>
References: <89350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89350/commits/2fc705b42f56b047ac21c34e72c1081aadde7d3a
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e231e7d6bcb9..3ac8f3a588a7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1504,6 +1504,10 @@ self: super: {
     };
   };
 
+  tdlib = super.tdlib.override {
+    tdjson = pkgs.tdlib;
+  };
+
   # hasn‘t bumped upper bounds
   # upstream: https://github.com/obsidiansystems/which/pull/6
   which = doJailbreak super.which;
