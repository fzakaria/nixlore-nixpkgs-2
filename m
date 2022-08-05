From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Simplify a deletion
Date: Fri, 05 Aug 2022 23:20:37 +0000
Message-ID: <185327.patch.4bcc392c40b9@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327/commits/4bcc392c40b9d9e7397d7e2baae7a9b9f87950ac
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 2c1105aa691b..54d66c83af7e 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -203,10 +203,8 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
 
       mv "$out/bin/Dafny" "$out/bin/dafny"
 
-      rm -f "$out/bin"/System.* "$out/bin"/Microsoft.*
-      rm -f "$out/bin"/NUnit3.* "$out/bin"/coverlet.*
-      rm -f "$out/bin"/ThirdPartyNotices.txt
-      rm -f "$out/bin"/XUnitExtensions
+      rm -f $out/bin/{coverlet,Microsoft,NUnit3,System}.*
+      rm -f $out/bin/{ThirdPartyNotices.txt,XUnitExtensions}
     '';
 
     meta = with lib; {
