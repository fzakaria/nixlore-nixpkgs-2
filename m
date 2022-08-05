From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Use fetchFromGitHub instead of fetchurl
Date: Fri, 05 Aug 2022 23:20:36 +0000
Message-ID: <185327.patch.23c8dbb43c1a@nixpkgs.nixlore.dev>
In-Reply-To: <185327@nixpkgs.nixlore.dev>
References: <185327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185327/commits/23c8dbb43c1a512e51f9b5510150755dda8546da
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/dotnet-packages.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/dotnet-packages.nix b/pkgs/top-level/dotnet-packages.nix
index 222a449a7c30..2c1105aa691b 100644
--- a/pkgs/top-level/dotnet-packages.nix
+++ b/pkgs/top-level/dotnet-packages.nix
@@ -176,9 +176,11 @@ let self = dotnetPackages // overrides; dotnetPackages = with self; {
     pname = "Dafny";
     version = "3.7.3";
 
-    src = fetchurl {
-      url = "https://github.com/Microsoft/dafny/archive/v${version}.tar.gz";
-      sha256 = "0w9g8smx54pvg1y5zs90awv9plgyz5nkrnqbzi9m6dymhybblvx5";
+    src = fetchFromGitHub {
+      owner = "Microsoft";
+      repo = "dafny";
+      rev = "v${version}";
+      sha256 = "1knv6zvpq0bnngmlwkcqgjpdkqsgbiihs6a0cycb8ssn18s4ippr";
     };
 
     preBuild = ''
