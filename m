From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/37] fixup: filter null
Date: Tue, 03 Nov 2020 11:05:37 +0000
Message-ID: <102613.patch.c3ccb03207d8@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/c3ccb03207d83fe1eb763d2c780f1f6ebbfa2e7b
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index a886aa64d0d7..b7905880dc33 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -113,7 +113,7 @@ let
   # Propagating Python modules is in principle fine, it is however unlikely one
   # would actually want to do that.
   # This is to be released in nixos-21.03 and should thus be removed in nixos-21.09.
-  partitionedPropagatedInputs = lib.lists.partition (x: lib.hasAttr "pythonModule" x) propagatedBuildInputs;
+  partitionedPropagatedInputs = lib.lists.partition (x: lib.hasAttr "pythonModule" x) (lib.filter (x: x != null) propagatedBuildInputs);
   propagatedPythonInputs = if lib.length partitionedPropagatedInputs.right > 0
     then
       lib.warn ''
