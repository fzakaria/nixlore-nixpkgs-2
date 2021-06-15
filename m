From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] check-updates.nix: Cleaned up script
Date: Tue, 15 Jun 2021 20:03:32 +0000
Message-ID: <126987.patch.d09cf14b01bc@nixpkgs.nixlore.dev>
In-Reply-To: <126987@nixpkgs.nixlore.dev>
References: <126987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126987/commits/d09cf14b01bcc9217dacf89c250b6cf719f1be40
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/check-updates.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/system/check-updates.nix b/nixos/modules/services/system/check-updates.nix
index 2eb535a18d88..b780ea62b558 100644
--- a/nixos/modules/services/system/check-updates.nix
+++ b/nixos/modules/services/system/check-updates.nix
@@ -81,10 +81,10 @@ in {
       path = with pkgs; [ coreutils curl gnused ];
 
       script = ''
-        current=$(cat /nix/var/nix/profiles/system/nixos-version | sed 's/.*\.\([0-9a-f]*\)$/\1/')
-
         if incoming=$(curl -sSNL ${cfg.channel}/git-revision 2>&1) ; then
+          current=$(cat /nix/var/nix/profiles/system/nixos-version | sed 's/.*\.\([0-9a-f]*\)$/\1/')
           length=$(echo -n $current | wc -c)
+
           incoming=$(echo -n $incoming | cut -c 1-$length)
           unset length
 
@@ -96,7 +96,6 @@ in {
           fi
         else
           error=$incoming
-          unset current
           unset incoming
           ${cfg.error-script}
         fi
