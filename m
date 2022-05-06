From: =?utf-8?q?F=C3=A9lix_Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pleroma: fix release cookie generator
Date: Fri, 06 May 2022 16:01:11 +0000
Message-ID: <171831.patch.16054d7e54fc@nixpkgs.nixlore.dev>
In-Reply-To: <171831@nixpkgs.nixlore.dev>
References: <171831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171831/commits/16054d7e54fca1067ef2cec8685129b0f671344f
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b9cfbcafdf0ca9573de1cdc06137c020e70e44a8 introduced a bug: hexdump was
not present in the path, we hence ended up generating empty release
cookies. This is a security issue.

This issue was fixed part of 71d9048f72e4ec7afffbcd562f14d53714110522
which has since been reverted by
96aaf29234d4dd39d3fcd49452039269f4730f4f.

Re-introducing the cookie generation fix and forcing the rotation of
the empty cookies.
---
 nixos/modules/services/networking/pleroma.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
index 9b8382392c0a..43f9236e2ffe 100644
--- a/nixos/modules/services/networking/pleroma.nix
+++ b/nixos/modules/services/networking/pleroma.nix
@@ -118,10 +118,10 @@ in {
         # Better be safe than sorry migration-wise.
         ExecStartPre =
           let preScript = pkgs.writers.writeBashBin "pleromaStartPre" ''
-            if [ ! -f /var/lib/pleroma/.cookie ]
+            if [ ! -f /var/lib/pleroma/.cookie ] || [ ! -s /var/lib/pleroma/.cookie ]
             then
               echo "Creating cookie file"
-              dd if=/dev/urandom bs=1 count=16 | hexdump -e '16/1 "%02x"' > /var/lib/pleroma/.cookie
+              dd if=/dev/urandom bs=1 count=16 | ${pkgs.hexdump}/bin/hexdump -e '16/1 "%02x"' > /var/lib/pleroma/.cookie
             fi
             ${cfg.package}/bin/pleroma_ctl migrate
           '';
