From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3.pkgs.awkward-cpp: depend on top-level cmake
Date: Fri, 04 Aug 2023 02:49:15 +0000
Message-ID: <247064.patch.d856935455c2@nixpkgs.nixlore.dev>
In-Reply-To: <247064@nixpkgs.nixlore.dev>
References: <247064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247064/commits/d856935455c241bcaf0315c1d8f3ce515e6a8c48
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this project uses scikit-build-core and does not declare its own
build dependency on the cmake PyPI module, it can depend on the tool by
itself.
---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 17f619f0649a..15c38e86f93d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -899,7 +899,9 @@ self: super: with self; {
 
   awkward = callPackage ../development/python-modules/awkward { };
 
-  awkward-cpp = callPackage ../development/python-modules/awkward-cpp { };
+  awkward-cpp = callPackage ../development/python-modules/awkward-cpp {
+    inherit (pkgs) cmake;
+  };
 
   aws-adfs = callPackage ../development/python-modules/aws-adfs { };
 
