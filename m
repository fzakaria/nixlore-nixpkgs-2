From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] Remove some binaries installed with Boogie that conflict with Dafny
Date: Sat, 29 Apr 2023 23:15:30 +0000
Message-ID: <229008.patch.d9f812d2fc54@nixpkgs.nixlore.dev>
In-Reply-To: <229008@nixpkgs.nixlore.dev>
References: <229008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229008/commits/d9f812d2fc5452a2794396a90e0ed6a2700adb0d
X-GitHub-Login: whonore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index d62ebf951845..0e32d554fc37 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -154,6 +154,9 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
 
     postFixup = ''
         ln -s "$out/bin/BoogieDriver" "$out/bin/boogie"
+        rm -f "$out/bin"/System.* "$out/bin"/Microsoft.*
+        rm -f "$out/bin"/NUnit3.*
+        rm -f "$out/bin"/*Tests
     '';
 
     meta = with lib; {
