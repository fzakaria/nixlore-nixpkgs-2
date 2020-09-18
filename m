From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.logging-effect: fix dependency resolution
Date: Fri, 18 Sep 2020 10:05:45 +0000
Message-ID: <98205.patch.66ff03f93d96@nixpkgs.nixlore.dev>
In-Reply-To: <98205@nixpkgs.nixlore.dev>
References: <98205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98205/commits/66ff03f93d96f8a1b0a3fed9fdfd9bea1a92843c
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 18ec7ea30212..055b5e61a6e5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1360,6 +1360,10 @@ self: super: {
     extraPrefix = "";
   });
 
+  logging-effect = markUnbroken (super.logging-effect.override {
+    unliftio-core = super.unliftio-core_0_2_0_1;
+  });
+
   # Missing -Iinclude parameter to doc-tests (pull has been accepted, so should be resolved when 0.5.3 released)
   # https://github.com/lehins/massiv/pull/104
   massiv = dontCheck super.massiv;
