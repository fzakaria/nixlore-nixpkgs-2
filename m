From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/beesd: avoid royal we
Date: Sun, 26 Dec 2021 15:55:54 +0000
Message-ID: <152246.patch.4aaa2ba5e621@nixpkgs.nixlore.dev>
In-Reply-To: <152246@nixpkgs.nixlore.dev>
References: <152246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152246/commits/4aaa2ba5e6216f566ba3f3496820a146a8b09fa9
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Charles Duffy <charles@dyfis.net>
---
 nixos/modules/services/misc/bees.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
index d2dc15dd4a2a..fa00d7e4f55d 100644
--- a/nixos/modules/services/misc/bees.nix
+++ b/nixos/modules/services/misc/bees.nix
@@ -21,8 +21,8 @@ let
         <para>
         This must be in a format usable by findmnt; that could be a key=value
         pair, or a bare path to a mount point.
-        We prefer bare paths as then the beesd service will be ordered after
-        mounting the path itself.
+        Using bare paths will allow systemd to start the beesd service only
+        after mounting the associated path.
       '';
       example = "LABEL=MyBulkDataDrive";
     };
