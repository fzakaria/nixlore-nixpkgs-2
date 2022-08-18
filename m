From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python-language-server: migrate lockfile generation to fetch-deps
Date: Thu, 18 Aug 2022 23:01:27 +0000
Message-ID: <187359.patch.bb025eefd689@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359/commits/bb025eefd6897519d1ebba01ba6b7c543234d592
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-language-server/updater.sh         | 22 ++-----------------
 1 file changed, 2 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/dotnet-modules/python-language-server/updater.sh b/pkgs/development/dotnet-modules/python-language-server/updater.sh
index 3e82ad842132..33ab153aee26 100755
--- a/pkgs/development/dotnet-modules/python-language-server/updater.sh
+++ b/pkgs/development/dotnet-modules/python-language-server/updater.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p gnused jq common-updater-scripts nuget-to-nix dotnet-sdk_3 nix-prefetch-git
+#!nix-shell -I nixpkgs=./. -i bash -p gnused jq common-updater-scripts nix-prefetch-git
 set -eo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
@@ -19,23 +19,5 @@ if [[ $new_rev == $old_rev ]]; then
 fi
 
 pushd ../../../..
-
 update-source-version python-language-server "$new_version" "$new_hash" --rev="$new_rev"
-store_src="$(nix-build -A python-language-server.src --no-out-link)"
-src="$(mktemp -d /tmp/pylang-server-src.XXX)"
-cp -rT "$store_src" "$src"
-chmod -R +w "$src"
-
-pushd "$src"
-
-export DOTNET_NOLOGO=1
-export DOTNET_CLI_TELEMETRY_OPTOUT=1
-
-mkdir ./nuget_pkgs
-dotnet restore src/LanguageServer/Impl/Microsoft.Python.LanguageServer.csproj --packages ./nuget_pkgs
-
-nuget-to-nix ./nuget_pkgs > "$deps_file"
-
-trap ''
-  rm -r "$src"
-'' EXIT
+$(nix-build -A python-language-server.fetch-deps --no-out-link) "$deps_file"
