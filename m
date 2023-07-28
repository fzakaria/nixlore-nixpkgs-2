From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alertmanager-bot: remove
Date: Fri, 28 Jul 2023 02:10:37 +0000
Message-ID: <245810.patch.530a7a5e43fb@nixpkgs.nixlore.dev>
In-Reply-To: <245810@nixpkgs.nixlore.dev>
References: <245810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245810/commits/530a7a5e43fbd67e3714ea31dad5eb493cfda094
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/alertmanager-bot/default.nix   | 35 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/servers/monitoring/alertmanager-bot/default.nix

diff --git a/pkgs/servers/monitoring/alertmanager-bot/default.nix b/pkgs/servers/monitoring/alertmanager-bot/default.nix
deleted file mode 100644
index beb2bf08d4b5..000000000000
--- a/pkgs/servers/monitoring/alertmanager-bot/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "alertmanager-bot";
-  version = "0.4.3";
-
-  src = fetchFromGitHub {
-    owner = "metalmatze";
-    repo = pname;
-    rev = version;
-    sha256 = "1hjfkksqb675gabzjc221b33h2m4s6qsanmkm382d3fyzqj71dh9";
-  };
-
-  vendorSha256 = null; #vendorSha256 = "";
-
-  postPatch = ''
-    sed "s;/templates/default.tmpl;$out/share&;" -i cmd/alertmanager-bot/main.go
-  '';
-
-  ldflags = [
-    "-s" "-w" "-X main.Version=v${version}" "-X main.Revision=${src.rev}"
-  ];
-
-  postInstall = ''
-    install -Dm644 -t $out/share/templates $src/default.tmpl
-  '';
-
-  meta = with lib; {
-    description = "Bot for Prometheus' Alertmanager";
-    homepage = "https://github.com/metalmatze/alertmanager-bot";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mmahut ];
-    broken = true; # vendor isn't reproducible with go > 1.17: nix-build -A $name.goModules --check
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e069cc0aa2ee..884bd0b3c5e6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -67,6 +67,7 @@ mapAliases ({
   aircrackng = throw "'aircrackng' has been renamed to/replaced by 'aircrack-ng'"; # Converted to throw 2022-02-22
   airfield = throw "airfield has been removed due to being unmaintained"; # Added 2023-05-19
   airtame = throw "airtame has been removed due to being unmaintained"; # Added 2022-01-19
+  alertmanager-bot = throw "alertmanager-bot is broken and has been archived by upstream" ; # Added 2023-07-28
   aleth = throw "aleth (previously packaged as cpp_ethereum) has been removed; abandoned upstream"; # Added 2020-11-30
   alsaLib = alsa-lib; # Added 2021-06-09
   alsaOss = alsa-oss; # Added 2021-06-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f396085da5ad..30e6a4d8e88c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27321,8 +27321,6 @@ with pkgs;
 
   alfred = callPackage ../os-specific/linux/batman-adv/alfred.nix { };
 
-  alertmanager-bot = callPackage ../servers/monitoring/alertmanager-bot { };
-
   alertmanager-irc-relay = callPackage ../servers/monitoring/alertmanager-irc-relay { };
 
   tinyalsa = callPackage ../os-specific/linux/tinyalsa { };
