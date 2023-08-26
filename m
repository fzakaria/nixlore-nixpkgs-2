From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/paperless: allow systemd services to read ca-certificates
Date: Sat, 26 Aug 2023 01:20:59 +0000
Message-ID: <251492.patch.31cc0e36c33a@nixpkgs.nixlore.dev>
In-Reply-To: <251492@nixpkgs.nixlore.dev>
References: <251492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251492/commits/31cc0e36c33ab7281c404cdf0140401bab3c16f4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a regression introduced with the update to 1.17.0.
Since this version paperless-ngx checks the ssl certificates of remote
email servers.

(cherry picked from commit 87f21ac4e69a6542a29310b49e7523f0e324a312)
---
 nixos/modules/services/misc/paperless.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 0ecfcb895c0c9..86cd3e2f43b27 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -41,6 +41,8 @@ let
       "-/etc/nsswitch.conf"
       "-/etc/hosts"
       "-/etc/localtime"
+      "-/etc/ssl/certs"
+      "-/etc/static/ssl/certs"
       "-/run/postgresql"
     ] ++ (optional enableRedis redisServer.unixSocket);
     BindPaths = [
