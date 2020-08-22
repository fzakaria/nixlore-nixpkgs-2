From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pandas: fix for darwin
Date: Sat, 22 Aug 2020 14:13:26 +0000
Message-ID: <95992.patch.b07b9291fa26@nixpkgs.nixlore.dev>
In-Reply-To: <95992@nixpkgs.nixlore.dev>
References: <95992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95992/commits/b07b9291fa268ba9082b89b3056bccb4647f79d6
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index cebb7c2b9383..b62eb7d1a1c7 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -58,6 +58,8 @@ in buildPythonPackage rec {
     xlwt
   ];
 
+  hardeningDisable = optional isDarwin "strictoverflow";
+
   # For OSX, we need to add a dependency on libcxx, which provides
   # `complex.h` and other libraries that pandas depends on to build.
   postPatch = optionalString isDarwin ''
