From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Some minor fixes, cleanup installed binaries for dafny
Date: Fri, 05 Aug 2022 23:20:35 +0000
Message-ID: <185327.patch.7310d267bd99@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327/commits/7310d267bd99fbe22cac5f35d2411704da3d5fc1
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index a3013ba4dea1..222a449a7c30 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -182,7 +182,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     };
 
     preBuild = ''
-      ln -s ${z3} Binaries/z3
+      ln -s ${pkgs.z3} Binaries/z3
     '';
 
     buildInputs = [ Boogie pkgs.jdk11 ];
@@ -203,7 +203,8 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
 
       rm -f "$out/bin"/System.* "$out/bin"/Microsoft.*
       rm -f "$out/bin"/NUnit3.* "$out/bin"/coverlet.*
-      rm -f "$out/bin"/*.Test
+      rm -f "$out/bin"/ThirdPartyNotices.txt
+      rm -f "$out/bin"/XUnitExtensions
     '';
 
     meta = with lib; {
