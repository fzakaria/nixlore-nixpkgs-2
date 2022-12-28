From: "Niklas Gollenstede" <n.gollenstede@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/syncoid: improve documentation
Date: Wed, 28 Dec 2022 15:37:41 +0000
Message-ID: <208121.patch.8d3bd95f17a6@nixpkgs.nixlore.dev>
In-Reply-To: <208121@nixpkgs.nixlore.dev>
References: <208121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208121/commits/8d3bd95f17a6efb0f29e7a2e4e7bbb80e04dd7a4
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a note on SSH key ownership when using different users for each `config.services.syncoid.commands`.
---
 nixos/modules/services/backup/syncoid.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
index c7be0354c7d5..7f795c3d39ec 100644
--- a/nixos/modules/services/backup/syncoid.nix
+++ b/nixos/modules/services/backup/syncoid.nix
@@ -208,6 +208,7 @@ in
             description = lib.mdDoc ''
               The local user for this transfer command, overriding {option}`services.syncoid.user`.
               With privilege delegation (i.e. with a user other than `root`), and when multiple commands involve the same dataset, it is important to use a different local user for each of those commands, as otherwise permissions can get removed when one command finishes, but the others are still in progress.
+              If different users are to use the same SSH key file, then that file has to be owned and readable by a group that the users have in common, but not be owned by any of the users, or OpenSSH will refuse to use the key as that user (e.g. `users.users.backup-to-''${target}.group = "backup"` and {command}`chown root:backup $sshKey ; chmod 640 $sshKey`).
             '';
           };
 
