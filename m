From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.elegy: mark broken
Date: Tue, 04 Oct 2022 13:34:30 +0000
Message-ID: <194419.patch.33ef09ae1fc6@nixpkgs.nixlore.dev>
In-Reply-To: <194419@nixpkgs.nixlore.dev>
References: <194419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194419/commits/33ef09ae1fc6a5ed68d8039670927783d817da44
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elegy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/elegy/default.nix b/pkgs/development/python-modules/elegy/default.nix
index f4e3249755c7..05b11528ea91 100644
--- a/pkgs/development/python-modules/elegy/default.nix
+++ b/pkgs/development/python-modules/elegy/default.nix
@@ -82,5 +82,10 @@ buildPythonPackage rec {
     homepage = "https://github.com/poets-ai/elegy";
     license = licenses.asl20;
     maintainers = with maintainers; [ ndl ];
+    # ERROR: Package 'elegy' requires a different Python: 3.10.7 not in '<3.10,>=3.7'
+    # See: https://github.com/poets-ai/elegy/blob/master/pyproject.toml#L20
+    # On unlocking Python version, several units tests fail. Such as:
+    # AttributeError: module 'jax' has no attribute 'tree_multimap'
+    broken = true; # at 2022-10-04
   };
 }
