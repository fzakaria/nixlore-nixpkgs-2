From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] baget: migrate lockfile generation to fetch-deps
Date: Thu, 18 Aug 2022 23:01:25 +0000
Message-ID: <187359.patch.c68b58fdd19f@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359/commits/c68b58fdd19f3f9a0518ce520925b279053723c6
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/baget/default.nix |  1 -
 pkgs/servers/web-apps/baget/updater.sh  | 20 ++------------------
 2 files changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/servers/web-apps/baget/default.nix b/pkgs/servers/web-apps/baget/default.nix
index d19bb2906b35..18176c89bba7 100644
--- a/pkgs/servers/web-apps/baget/default.nix
+++ b/pkgs/servers/web-apps/baget/default.nix
@@ -23,7 +23,6 @@ buildDotnetModule rec {
     description = "A lightweight NuGet and symbol server";
     license = licenses.mit;
     homepage = "https://loic-sharma.github.io/BaGet/";
-    platforms = platforms.all;
     maintainers = [ maintainers.abbradar ];
   };
 }
diff --git a/pkgs/servers/web-apps/baget/updater.sh b/pkgs/servers/web-apps/baget/updater.sh
index 60f780e2a805..65b8ab093ea9 100755
--- a/pkgs/servers/web-apps/baget/updater.sh
+++ b/pkgs/servers/web-apps/baget/updater.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p gnused jq common-updater-scripts nuget-to-nix dotnet-sdk_3 nix-prefetch-github
+#!nix-shell -I nixpkgs=./. -i bash -p gnused jq common-updater-scripts nix-prefetch-github
 set -eo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
@@ -21,20 +21,4 @@ rm repo_info
 pushd ../../../..
 
 update-source-version baget "$new_version" "$new_hash"
-store_src="$(nix-build -A baget.src --no-out-link)"
-src="$(mktemp -d /tmp/baget-src.XXX)"
-cp -rT "$store_src" "$src"
-
-trap 'rm -r "$src"' EXIT
-
-chmod -R +w "$src"
-
-pushd "$src"
-
-export DOTNET_NOLOGO=1
-export DOTNET_CLI_TELEMETRY_OPTOUT=1
-
-mkdir ./nuget_pkgs
-dotnet restore src/BaGet/BaGet.csproj --packages ./nuget_pkgs
-
-nuget-to-nix ./nuget_pkgs > "$deps_file"
+$(nix-build -A baget.fetch-deps --no-out-link) "$deps_file"
