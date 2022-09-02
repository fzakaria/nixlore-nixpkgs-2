From: "Yoan Tournade" <y@yoantournade.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add BORG_RSH entry under an environment option
Date: Fri, 02 Sep 2022 14:02:52 +0000
Message-ID: <189465.patch.2790237c02cf@nixpkgs.nixlore.dev>
In-Reply-To: <189465@nixpkgs.nixlore.dev>
References: <189465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189465/commits/2790237c02cf7903172aa8fd007aa7fe4b67412a
X-GitHub-Login: MonsieurV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.xml b/nixos/modules/services/backup/borgbackup.xml
index 8f623c936568..f38064f86775 100644
--- a/nixos/modules/services/backup/borgbackup.xml
+++ b/nixos/modules/services/backup/borgbackup.xml
@@ -179,7 +179,7 @@ sudo borg init --encryption=repokey-blake2  \
           mode = "repokey-blake2";
           passCommand = "cat /run/keys/borgbackup_passphrase";
         };
-        BORG_RSH = "ssh -i /run/keys/id_ed25519_borgbase";
+        environment = { BORG_RSH = "ssh -i /run/keys/id_ed25519_borgbase"; };
         compression = "auto,lzma";
         startAt = "daily";
     };
