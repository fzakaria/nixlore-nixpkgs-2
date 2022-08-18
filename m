From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] discordchatexporter-cli: migrate lockfile generation to fetch-deps
Date: Thu, 18 Aug 2022 23:01:28 +0000
Message-ID: <187359.patch.b86d4e16e5f3@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359/commits/b86d4e16e5f3739ae4e2b8938b241c9411787615
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backup/discordchatexporter-cli/updater.sh   | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/backup/discordchatexporter-cli/updater.sh b/pkgs/tools/backup/discordchatexporter-cli/updater.sh
index c33b318d25b1..6628cceaa958 100755
--- a/pkgs/tools/backup/discordchatexporter-cli/updater.sh
+++ b/pkgs/tools/backup/discordchatexporter-cli/updater.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts nuget-to-nix dotnet-sdk_6
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
 set -eo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
@@ -14,17 +14,4 @@ fi
 
 cd ../../../..
 update-source-version discordchatexporter-cli "$new_version"
-store_src="$(nix-build . -A discordchatexporter-cli.src --no-out-link)"
-src="$(mktemp -d /tmp/discordexporter-src.XXX)"
-cp -rT "$store_src" "$src"
-chmod -R +w "$src"
-
-pushd "$src"
-
-mkdir ./nuget_tmp.packages
-dotnet restore DiscordChatExporter.Cli/DiscordChatExporter.Cli.csproj --packages ./nuget_tmp.packages
-
-nuget-to-nix ./nuget_tmp.packages > "$deps_file"
-
-popd
-rm -r "$src"
+$(nix-build -A discordchatexporter-cli.fetch-deps --no-out-link) "$deps_file"
