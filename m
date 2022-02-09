From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildDotnetModule: allow specifying url in nugetDeps
Date: Wed, 09 Feb 2022 02:22:27 +0000
Message-ID: <158739.patch.e2876a3fc0ca@nixpkgs.nixlore.dev>
In-Reply-To: <158739@nixpkgs.nixlore.dev>
References: <158739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158739/commits/e2876a3fc0ca096c27f22318a8adb0d5d76d94f2
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-dotnet-module/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
index 49a61f4e5d6d..69abbedbc903 100644
--- a/pkgs/build-support/build-dotnet-module/default.nix
+++ b/pkgs/build-support/build-dotnet-module/default.nix
@@ -68,10 +68,9 @@ assert nugetDeps == null -> throw "Defining the `nugetDeps` attribute is require
 
 let
   _nugetDeps = linkFarmFromDrvs "${name}-nuget-deps" (import nugetDeps {
-    fetchNuGet = { pname, version, sha256 }: fetchurl {
+    fetchNuGet = { pname, version, url ? "https://www.nuget.org/api/v2/package/${pname}/${version}", sha256 }: fetchurl {
       name = "${pname}-${version}.nupkg";
-      url = "https://www.nuget.org/api/v2/package/${pname}/${version}";
-      inherit sha256;
+      inherit url sha256;
     };
   });
   _localDeps = linkFarmFromDrvs "${name}-local-nuget-deps" projectReferences;
