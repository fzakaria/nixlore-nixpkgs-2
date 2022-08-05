From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Simplify a deletion in Boogie
Date: Fri, 05 Aug 2022 23:20:38 +0000
Message-ID: <185327.patch.394b0636c90e@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327/commits/394b0636c90ea6de8ccdc38de53d9f85cb855b3f
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 54d66c83af7e..e1e0669b0db2 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -152,9 +152,7 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
 
     postFixup = ''
         ln -s "$out/bin/BoogieDriver" "$out/bin/boogie"
-        rm -f "$out/bin"/System.* "$out/bin"/Microsoft.*
-        rm -f "$out/bin"/NUnit3.*
-        rm -f "$out/bin"/*Tests
+        rm -f $out/bin/{Microsoft,NUnit3,System}.* "$out/bin"/*Tests
     '';
 
     meta = with lib; {
