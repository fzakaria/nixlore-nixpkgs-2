From: "Evan Petousis" <evan@petousis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildDotnetModule: use platform-agnostic cp format
Date: Mon, 01 Aug 2022 08:12:50 +0000
Message-ID: <184499.patch.d7728dfc671c@nixpkgs.nixlore.dev>
In-Reply-To: <184499@nixpkgs.nixlore.dev>
References: <184499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184499/commits/d7728dfc671c56a1929665abd1e2fd07d64360e1
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cp on macOS doesn't support the -T flag, which causes the fetch-deps
script to fail. Appending `/.` to the source argument replicates the
same functionality.
---
 pkgs/build-support/dotnet/build-dotnet-module/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 1a5d499929ac..5ccff2f2a198 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -145,7 +145,7 @@ in stdenvNoCC.mkDerivation (args // {
 
       store_src="${srcOnly args}"
       src="$(mktemp -d /tmp/${pname}.XXX)"
-      cp -rT "$store_src" "$src"
+      cp -r "$store_src/." "$src"
       chmod -R +w "$src"
 
       trap "rm -rf $src $HOME" EXIT
