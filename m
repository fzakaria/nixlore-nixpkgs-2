From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] Simplify a deletion in Boogie
Date: Sat, 29 Apr 2023 23:15:35 +0000
Message-ID: <229008.patch.09d1509ad36c@nixpkgs.nixlore.dev>
In-Reply-To: <229008@nixpkgs.nixlore.dev>
References: <229008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229008/commits/09d1509ad36c538eea526d04b9f8fe4585b2fbf6
X-GitHub-Login: whonore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index e9175b6909e7..53d9d51ad4c6 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -154,9 +154,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
 
     postFixup = ''
         ln -s "$out/bin/BoogieDriver" "$out/bin/boogie"
-        rm -f "$out/bin"/System.* "$out/bin"/Microsoft.*
-        rm -f "$out/bin"/NUnit3.*
-        rm -f "$out/bin"/*Tests
+        rm -f $out/bin/{Microsoft,NUnit3,System}.* "$out/bin"/*Tests
     '';
 
     meta = with lib; {
