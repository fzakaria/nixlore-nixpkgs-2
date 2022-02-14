From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediaelch: add updateScript
Date: Mon, 14 Feb 2022 16:40:49 +0000
Message-ID: <160006.patch.a21c30833924@nixpkgs.nixlore.dev>
In-Reply-To: <160006@nixpkgs.nixlore.dev>
References: <160006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160006/commits/a21c3083392404f2c1420c31d731edae616b0781
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mediaelch/default.nix | 2 ++
 pkgs/applications/misc/mediaelch/update.sh   | 7 +++++++
 2 files changed, 9 insertions(+)
 create mode 100755 pkgs/applications/misc/mediaelch/update.sh

diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
index aae492c63cda..1fae9ffe53d1 100644
--- a/pkgs/applications/misc/mediaelch/default.nix
+++ b/pkgs/applications/misc/mediaelch/default.nix
@@ -38,6 +38,8 @@ mkDerivation rec {
     substituteInPlace MediaElch.pro --replace "/usr" "$out"
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     homepage = "https://mediaelch.de/mediaelch/";
     description = "Media Manager for Kodi";
diff --git a/pkgs/applications/misc/mediaelch/update.sh b/pkgs/applications/misc/mediaelch/update.sh
new file mode 100755
index 000000000000..7e6b88acd741
--- /dev/null
+++ b/pkgs/applications/misc/mediaelch/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+latestTag=$(curl https://api.github.com/repos/Komet/MediaElch/tags | jq -r '.[] | .name' | sort --version-sort | tail -1)
+version="$(expr $latestTag : 'v\(.*\)')"
+
+update-source-version mediaelch "$version"
