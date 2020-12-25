From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] psqueues: jailbreak to fix the build
Date: Fri, 25 Dec 2020 20:11:23 +0000
Message-ID: <107593.patch.59bc34d3e4d7@nixpkgs.nixlore.dev>
In-Reply-To: <107593@nixpkgs.nixlore.dev>
References: <107593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107593/commits/59bc34d3e4d75feb575b0a597a9be201fb2bffc4
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d844aaed54c8..71228a9cd99f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1531,4 +1531,7 @@ self: super: {
   apecs-physics = addPkgconfigDepends super.apecs-physics
     (pkgs.lib.optional pkgs.stdenv.isDarwin pkgs.darwin.apple_sdk.frameworks.ApplicationServices);
 
+  # Break out of overspecified constraint on QuickCheck.
+  psqueues = doJailbreak super.psqueues;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
