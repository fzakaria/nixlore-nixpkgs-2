From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Some minor fixes, cleanup installed binaries for dafny
Date: Sat, 29 Apr 2023 23:15:32 +0000
Message-ID: <229008.patch.d9b3d774486f@nixpkgs.nixlore.dev>
In-Reply-To: <229008@nixpkgs.nixlore.dev>
References: <229008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229008/commits/d9b3d774486f76dfa4c930b86e9a912e454e2220
X-GitHub-Login: whonore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 53459daaa1f7..effdaf726c94 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -184,7 +184,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     };
 
     preBuild = ''
-      ln -s ${z3} Binaries/z3
+      ln -s ${pkgs.z3} Binaries/z3
     '';
 
     buildInputs = [ Boogie pkgs.jdk11 ];
@@ -205,7 +205,8 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
 
       rm -f "$out/bin"/System.* "$out/bin"/Microsoft.*
       rm -f "$out/bin"/NUnit3.* "$out/bin"/coverlet.*
-      rm -f "$out/bin"/*.Test
+      rm -f "$out/bin"/ThirdPartyNotices.txt
+      rm -f "$out/bin"/XUnitExtensions
     '';
 
     meta = with lib; {
