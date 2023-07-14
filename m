From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] haskellPackages.optics: temporarily disable tests
Date: Fri, 14 Jul 2023 17:03:11 +0000
Message-ID: <243514.patch.c4b23c7e7e46@nixpkgs.nixlore.dev>
In-Reply-To: <243514@nixpkgs.nixlore.dev>
References: <243514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243514/commits/c4b23c7e7e462d039692f643c68add735ef3ecc3
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b3b71d3a3e96..e8f46d75e032 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2490,6 +2490,11 @@ self: super: {
     testTarget = "tests";
   }) super.conduit-aeson;
 
+  # Tests have a dependency on a certain version of the inspection-testing
+  # library.  This is fixed in the next point release, so this override is
+  # likely safe to remove when the assertion starts failing.
+  optics = assert super.optics.version == "0.4.2"; dontCheck super.optics;
+
   # Disabling doctests.
   regex-tdfa = overrideCabal {
     testTarget = "regex-tdfa-unittest";
