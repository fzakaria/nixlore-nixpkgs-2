From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Fixed deps.nix -> nuget-deps.nix
Date: Tue, 26 Apr 2022 16:27:58 +0000
Message-ID: <170443.patch.dd6488534885@nixpkgs.nixlore.dev>
In-Reply-To: <170443@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443/commits/dd6488534885683862b7fe52cae5509d6d7411b3
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue5/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ue5/default.nix b/pkgs/games/ue5/default.nix
index 99ac6cec1c2f..fcb6c0d53281 100644
--- a/pkgs/games/ue5/default.nix
+++ b/pkgs/games/ue5/default.nix
@@ -23,7 +23,7 @@ let
   };
 
   # From buildDotnetModule
-  _nugetDeps = linkFarmFromDrvs "ue5-nuget-deps" (import ./deps.nix {
+  _nugetDeps = linkFarmFromDrvs "ue5-nuget-deps" (import ./nuget-deps.nix {
     fetchNuGet = { name, version, sha256 }: fetchurl {
       name = "nuget-${name}-${version}.nupkg";
       url = "https://www.nuget.org/api/v2/package/${name}/${version}";
