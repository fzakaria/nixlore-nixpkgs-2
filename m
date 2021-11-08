From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nuget-to-nix: update to use pname instead of name
Date: Mon, 08 Nov 2021 17:22:24 +0000
Message-ID: <145090.patch.81eb599e8d66@nixpkgs.nixlore.dev>
In-Reply-To: <145090@nixpkgs.nixlore.dev>
References: <145090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145090/commits/81eb599e8d662940f451aee1f6fcb3af24c1b655
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/btcpayserver/deps.nix         | 838 ++++++++--------
 .../blockchains/nbxplorer/deps.nix            | 432 ++++-----
 .../blockchains/nbxplorer/util/create-deps.sh |   4 +-
 .../applications/misc/ArchiSteamFarm/deps.nix | 578 +++++------
 .../build-dotnet-module/default.nix           |   6 +-
 .../python-language-server/deps.nix           | 238 ++---
 .../tools/misc/netcoredbg/deps.nix            | 164 ++--
 pkgs/games/osu-lazer/default.nix              |   6 +-
 pkgs/games/osu-lazer/deps.nix                 | 720 +++++++-------
 pkgs/misc/emulators/ryujinx/deps.nix          | 448 ++++-----
 pkgs/servers/jackett/deps.nix                 | 714 +++++++-------
 pkgs/servers/jellyfin/default.nix             |   6 +-
 pkgs/servers/jellyfin/nuget-deps.nix          | 906 +++++++++---------
 pkgs/servers/nosql/eventstore/create-deps.sh  |   6 +-
 pkgs/servers/nosql/eventstore/deps.nix        | 252 ++---
 pkgs/tools/X11/opentabletdriver/deps.nix      | 348 +++----
 .../backup/discordchatexporter-cli/deps.nix   |  28 +-
 pkgs/tools/games/opentracker/deps.nix         | 452 ++++-----
 pkgs/tools/misc/depotdownloader/deps.nix      |  14 +-
 19 files changed, 3080 insertions(+), 3080 deletions(-)

[nixlore: this patch is 838278 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/blockchains/btcpayserver/deps.nix b/pkgs/applications/blockchains/btcpayserver/deps.nix
diff --git a/pkgs/applications/blockchains/nbxplorer/deps.nix b/pkgs/applications/blockchains/nbxplorer/deps.nix
diff --git a/pkgs/applications/blockchains/nbxplorer/util/create-deps.sh b/pkgs/applications/blockchains/nbxplorer/util/create-deps.sh
diff --git a/pkgs/applications/misc/ArchiSteamFarm/deps.nix b/pkgs/applications/misc/ArchiSteamFarm/deps.nix
diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
diff --git a/pkgs/development/dotnet-modules/python-language-server/deps.nix b/pkgs/development/dotnet-modules/python-language-server/deps.nix
diff --git a/pkgs/development/tools/misc/netcoredbg/deps.nix b/pkgs/development/tools/misc/netcoredbg/deps.nix
diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
diff --git a/pkgs/games/osu-lazer/deps.nix b/pkgs/games/osu-lazer/deps.nix
diff --git a/pkgs/misc/emulators/ryujinx/deps.nix b/pkgs/misc/emulators/ryujinx/deps.nix
diff --git a/pkgs/servers/jackett/deps.nix b/pkgs/servers/jackett/deps.nix
diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
diff --git a/pkgs/servers/jellyfin/nuget-deps.nix b/pkgs/servers/jellyfin/nuget-deps.nix
diff --git a/pkgs/servers/nosql/eventstore/create-deps.sh b/pkgs/servers/nosql/eventstore/create-deps.sh
diff --git a/pkgs/servers/nosql/eventstore/deps.nix b/pkgs/servers/nosql/eventstore/deps.nix
diff --git a/pkgs/tools/X11/opentabletdriver/deps.nix b/pkgs/tools/X11/opentabletdriver/deps.nix
diff --git a/pkgs/tools/backup/discordchatexporter-cli/deps.nix b/pkgs/tools/backup/discordchatexporter-cli/deps.nix
diff --git a/pkgs/tools/games/opentracker/deps.nix b/pkgs/tools/games/opentracker/deps.nix
diff --git a/pkgs/tools/misc/depotdownloader/deps.nix b/pkgs/tools/misc/depotdownloader/deps.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/81eb599e8d662940f451aee1f6fcb3af24c1b655.patch
