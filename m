From: "Micah Tanner" <micahrocz777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/navidrome: accept DataFolder option
Date: Sun, 17 Sep 2023 16:48:52 +0000
Message-ID: <255707.patch.7d9e3e510b17@nixpkgs.nixlore.dev>
In-Reply-To: <255707@nixpkgs.nixlore.dev>
References: <255707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255707/commits/7d9e3e510b17eecd13922225c5e71d9b1fd92925
X-GitHub-Login: micahsoftdotexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/navidrome.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index e18e61eb6d44..5dc751a4b670 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -46,6 +46,7 @@ in {
         RuntimeDirectory = "navidrome";
         RootDirectory = "/run/navidrome";
         ReadWritePaths = "";
+        BindPaths = lib.optional (cfg.settings ? DataFolder) cfg.settings.DataFolder;
         BindReadOnlyPaths = [
           # navidrome uses online services to download additional album metadata / covers
           "${config.environment.etc."ssl/certs/ca-certificates.crt".source}:/etc/ssl/certs/ca-certificates.crt"
