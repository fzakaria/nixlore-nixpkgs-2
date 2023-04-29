From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Simplify a deletion
Date: Sat, 29 Apr 2023 23:15:34 +0000
Message-ID: <229008.patch.4e5d7a4ca0d0@nixpkgs.nixlore.dev>
In-Reply-To: <229008@nixpkgs.nixlore.dev>
References: <229008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229008/commits/4e5d7a4ca0d09e37672579b453d1af210ee6ca52
X-GitHub-Login: whonore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index d357d3fdb95f..e9175b6909e7 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -205,10 +205,8 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
 
       mv "$out/bin/Dafny" "$out/bin/dafny"
 
-      rm -f "$out/bin"/System.* "$out/bin"/Microsoft.*
-      rm -f "$out/bin"/NUnit3.* "$out/bin"/coverlet.*
-      rm -f "$out/bin"/ThirdPartyNotices.txt
-      rm -f "$out/bin"/XUnitExtensions
+      rm -f $out/bin/{coverlet,Microsoft,NUnit3,System}.*
+      rm -f $out/bin/{ThirdPartyNotices.txt,XUnitExtensions}
     '';
 
     meta = with lib; {
