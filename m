From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nextcloud: recommend to use latest version (v20)
Date: Tue, 05 Jan 2021 21:40:59 +0000
Message-ID: <108520.patch.754adeac1df3@nixpkgs.nixlore.dev>
In-Reply-To: <108520@nixpkgs.nixlore.dev>
References: <108520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108520/commits/754adeac1df3736ff572ef9332740a31477a78ab
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested in #108419
---
 nixos/modules/services/web-apps/nextcloud.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 519bb433e098..4940b8ae10e2 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -360,6 +360,10 @@ in {
           nextcloud19. If not, please upgrade to nextcloud18 first since Nextcloud doesn't
           support upgrades that skip multiple versions (i.e. an upgrade from 17 to 19 isn't
           possible, but an upgrade from 18 to 19).
+        '')
+        ++ (optional (versionOlder cfg.package.version "20") ''
+          The latest Nextcloud release is v20 which can be installed by setting
+          `services.nextcloud.package` to `pkgs.nextcloud20`.
         '');
 
       services.nextcloud.package = with pkgs;
