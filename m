From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchNuGet: add support for sri hashes
Date: Fri, 23 Sep 2022 18:13:48 +0000
Message-ID: <192656.patch.aefcb9ca4b82@nixpkgs.nixlore.dev>
In-Reply-To: <192656@nixpkgs.nixlore.dev>
References: <192656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192656/commits/aefcb9ca4b8275d8d5ad8f4addbe15dce9274fb3
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/fetchnuget/default.nix      | 7 +++++--
 pkgs/build-support/dotnet/make-nuget-deps/default.nix | 4 ++--
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/dotnet/fetchnuget/default.nix b/pkgs/build-support/dotnet/fetchnuget/default.nix
index 061da746cead..39dcf9577b30 100644
--- a/pkgs/build-support/dotnet/fetchnuget/default.nix
+++ b/pkgs/build-support/dotnet/fetchnuget/default.nix
@@ -4,16 +4,19 @@ attrs @
 { pname
 , version
 , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}"
+, hash ? ""
 , sha256 ? ""
 , md5 ? ""
 , ...
 }:
 if md5 != "" then
-  throw "fetchnuget does not support md5 anymore, please use sha256"
+  throw "fetchnuget does not support md5 anymore, please use sha256/hash"
+else if hash != "" && sha256 != "" then
+  throw "multiple hashes passed to fetchNuGet"
 else
   buildDotnetPackage ({
     src = fetchurl {
-      inherit url sha256;
+      inherit url sha256 hash;
       name = "${pname}.${version}.zip";
     };
 
diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
index 723646c5fdca..008f1a4d6426 100644
--- a/pkgs/build-support/dotnet/make-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
@@ -1,10 +1,10 @@
 { linkFarmFromDrvs, fetchurl }:
 { name, nugetDeps }:
 linkFarmFromDrvs "${name}-nuget-deps" (nugetDeps {
-  fetchNuGet = { pname, version, sha256
+  fetchNuGet = { pname, version, sha256 ? "", hash ? ""
     , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}" }:
     fetchurl {
       name = "${pname}.${version}.nupkg";
-      inherit url sha256;
+      inherit url sha256 hash;
     };
 })
