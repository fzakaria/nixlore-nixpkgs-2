From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] HACK: add script to run all fetch-deps
Date: Thu, 08 Sep 2022 13:05:49 +0000
Message-ID: <190330.patch.a3b3373670e7@nixpkgs.nixlore.dev>
In-Reply-To: <190330@nixpkgs.nixlore.dev>
References: <190330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190330/commits/a3b3373670e7691a9d6f783e9052b2f018c5aa7b
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 fetch-all | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100755 fetch-all

diff --git a/fetch-all b/fetch-all
new file mode 100755
index 000000000000..11a3ab84c802
--- /dev/null
+++ b/fetch-all
@@ -0,0 +1,15 @@
+#!/bin/sh -e
+$(nix-build -A github-runner.createDepsFile --no-out-link)/bin/create-deps-file pkgs/development/tools/continuous-integration/github-runner/deps.nix
+$(nix-build -A ryujinx.fetch-deps --no-out-link) pkgs/applications/emulators/ryujinx/deps.nix
+$(nix-build -A pinta.fetch-deps --no-out-link) pkgs/applications/graphics/pinta/deps.nix
+$(nix-build -A ArchiSteamFarm.fetch-deps --no-out-link) pkgs/applications/misc/ArchiSteamFarm/deps.nix
+$(nix-build -A python-language-server.fetch-deps --no-out-link) pkgs/development/dotnet-modules/python-language-server/deps.nix
+$(nix-build -A omnisharp-roslyn.fetch-deps --no-out-link) pkgs/development/tools/omnisharp-roslyn/deps.nix
+$(nix-build -A osu-lazer.fetch-deps --no-out-link) pkgs/games/osu-lazer/deps.nix
+$(nix-build -A xivlauncher.fetch-deps --no-out-link) pkgs/games/xivlauncher/deps.nix
+$(nix-build -A jellyfin.fetch-deps --no-out-link) pkgs/servers/jellyfin/nuget-deps.nix
+$(nix-build -A eventstore.fetch-deps --no-out-link) pkgs/servers/nosql/eventstore/deps.nix
+$(nix-build -A baget.fetch-deps --no-out-link) pkgs/servers/web-apps/baget/deps.nix
+$(nix-build -A opentabletdriver.fetch-deps --no-out-link) pkgs/tools/X11/opentabletdriver/deps.nix
+$(nix-build -A discordchatexporter-cli.fetch-deps --no-out-link) pkgs/tools/backup/discordchatexporter-cli/deps.nix
+$(nix-build -A depotdownloader.fetch-deps --no-out-link) pkgs/tools/misc/depotdownloader/deps.nix
