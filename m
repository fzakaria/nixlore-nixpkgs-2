From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages: enforce normalized names
Date: Sat, 29 Aug 2020 07:25:38 +0000
Message-ID: <96586.patch.f2f91aabea1a@nixpkgs.nixlore.dev>
In-Reply-To: <96586@nixpkgs.nixlore.dev>
References: <96586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96586/commits/f2f91aabea1aead4dfb735f5a77b1965c80a15e7
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We prefer to have normalized attribute names as these are predictable.
This is also useful for generators such as mach-nix and the home-manager
plugins generator.
---
 pkgs/top-level/python-packages.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 044f30e76174..aeaf4de986ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7946,4 +7946,18 @@ in {
 
 });
 
-in fix' (extends overrides packages)
+  # Require normalized attribute names as these are predictable.
+  # https://www.python.org/dev/peps/pep-0503/#normalized-names
+  # Packages starting with a number we require to have a underscore as prefix.
+  # Variants that represent a different version are allowed, but should be avoided.
+  # Variants that have been build differently, or e.g. include plugins, are not allowed
+  # and should be moved to the passthru. It is not possible to distinguish such
+  # variants from invalid attribute names.
+  isNormalized = name: (builtins.match "^([_])?(([a-z0-9])+(-([a-z0-9])+)*)(_[0-9]+)*$" name) != null;
+  #isNormalized = name: name == requiredName name;
+  # TODO: replace multiple runs of a character with a single dash. Its rare though.
+  requiredName = name: replaceStrings ["_" "."] ["-" "-"] (toLower name);
+  # Normalize only Python packages.
+  normalizedNames = name: value: if !(value?requiredPythonModules) then value else if isNormalized name then value else throw "The attribute '${name}' should be normalized to '${requiredName name}'";
+
+in mapAttrs normalizedNames (fix' (extends overrides packages))
