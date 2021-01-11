From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/36] haskell-lukko: jailbreak to fix the build with the latest version of tasty
Date: Mon, 11 Jan 2021 09:59:54 +0000
Message-ID: <109011.patch.6c3e331e1c2f@nixpkgs.nixlore.dev>
In-Reply-To: <109011@nixpkgs.nixlore.dev>
References: <109011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109011/commits/6c3e331e1c2f5323ff03c8be3d6262c34b683194
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fc8231cc0d57..ebb0c9bd2b35 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1564,4 +1564,7 @@ self: super: {
   # https://github.com/input-output-hk/nothunks/issues/9
   nothunks = doJailbreak super.nothunks;
 
+  # Allow building with recent versions of tasty.
+  lukko = doJailbreak super.lukko;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
