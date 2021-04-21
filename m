From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alertmanager-bot: pass version and revision variables
Date: Wed, 21 Apr 2021 12:58:43 +0000
Message-ID: <120054.patch.ea1a726b9c1c@nixpkgs.nixlore.dev>
In-Reply-To: <120054@nixpkgs.nixlore.dev>
References: <120054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120054/commits/ea1a726b9c1ca621b9a7c378f5a8cc8fe08aceab
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bot outputs its own version/revision in the log during startup and
also in a response to the `/status` command.

So make sure both version and revision are set.
---
 pkgs/servers/monitoring/alertmanager-bot/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/monitoring/alertmanager-bot/default.nix b/pkgs/servers/monitoring/alertmanager-bot/default.nix
index 1eaaf01578fe..9fb364de1915 100644
--- a/pkgs/servers/monitoring/alertmanager-bot/default.nix
+++ b/pkgs/servers/monitoring/alertmanager-bot/default.nix
@@ -17,6 +17,12 @@ buildGoModule rec {
     sed "s;/templates/default.tmpl;$out/share&;" -i cmd/alertmanager-bot/main.go
   '';
 
+  preBuild = ''
+    export buildFlagsArray=(
+      "-ldflags=-s -w -X main.Version=v${version} -X main.Revision=${src.rev}"
+    )
+  '';
+
   postInstall = ''
     install -Dm644 -t $out/share/templates $src/default.tmpl
   '';
