From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ArchiSteamFarm: fix suggestions
Date: Thu, 11 Nov 2021 20:42:22 +0000
Message-ID: <145542.patch.5a633507c23e@nixpkgs.nixlore.dev>
In-Reply-To: <145542@nixpkgs.nixlore.dev>
References: <145542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145542/commits/5a633507c23e4e82a881239e3f04e9e66a231ded
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ArchiSteamFarm/default.nix |  7 ++++---
 pkgs/applications/misc/ArchiSteamFarm/updater.sh  | 14 ++++++++------
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
index f21b373c5aec..bae763972d12 100644
--- a/pkgs/applications/misc/ArchiSteamFarm/default.nix
+++ b/pkgs/applications/misc/ArchiSteamFarm/default.nix
@@ -15,7 +15,7 @@ buildDotnetModule rec {
     owner = "justarchinet";
     repo = pname;
     rev = version;
-    sha256 = "0y69yazayrww5xywkbcgqjspz95hy73qnnx8dkkfhrl7laczqk8z";
+    sha256 = "sha256-H038maKHZujmbKhbi8fxsKR/tcSPrcl9L5xnr77yyXg=";
   };
 
   dotnet-runtime = dotnetCorePackages.aspnetcore_5_0;
@@ -40,12 +40,13 @@ buildDotnetModule rec {
     )
   '';
 
+  passthru.updateScript = ./updater.sh;
+
   meta = with lib; {
     description = "Application with primary purpose of idling Steam cards from multiple accounts simultaneously";
     homepage = "https://github.com/JustArchiNET/ArchiSteamFarm";
     license = licenses.asl20;
     platforms = dotnetCorePackages.aspnetcore_5_0.meta.platforms;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ SuperSandro2000 legendofmiracles ];
   };
-  passthru.updateScript = ./updater.sh;
 }
diff --git a/pkgs/applications/misc/ArchiSteamFarm/updater.sh b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
index d5a8e7753434..399ab975fd30 100755
--- a/pkgs/applications/misc/ArchiSteamFarm/updater.sh
+++ b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
@@ -1,11 +1,11 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts nuget-to-nix dotnet-sdk_5
+#!nix-shell -i bash -p curl gnused jq common-updater-scripts nuget-to-nix dotnet-sdk_5
 set -eo pipefail
 cd "$(dirname "${BASH_SOURCE[0]}")"
 
-deps_file="$(realpath "./deps.nix")"
+deps_file="$(realpath ./deps.nix)"
 
-new_version="$(curl -s "https://api.github.com/repos/JustArchiNET/ArchiSteamFarm/releases?per_page=1" | jq -r '.[0].tag_name')"
+new_version="$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s "https://api.github.com/repos/JustArchiNET/ArchiSteamFarm/releases" | jq -r  'map(select(.prerelease == false)) | .[0].tag_name')"
 old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./default.nix)"
 
 if [[ "$new_version" == "$old_version" ]]; then
@@ -15,7 +15,7 @@ fi
 
 cd ../../../..
 update-source-version ArchiSteamFarm "$new_version"
-store_src="$(nix-build . -A ArchiSteamFarm.src --no-out-link)"
+store_src="$(nix-build -A ArchiSteamFarm.src --no-out-link)"
 src="$(mktemp -d /tmp/ArchiSteamFarm-src.XXX)"
 cp -rT "$store_src" "$src"
 chmod -R +w "$src"
@@ -30,5 +30,7 @@ dotnet restore ArchiSteamFarm.sln --packages ./nuget_pkgs
 
 nuget-to-nix ./nuget_pkgs > "$deps_file"
 
-popd
-rm -r "$src"
+trap ''
+  popd
+  rm -r "$src"
+'' EXIT
