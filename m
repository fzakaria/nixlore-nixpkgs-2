From: "Jinnah Ali-Clarke" <jinnah@noredink.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgbackup: add `Type = "oneshot"` to generated backup service(s)
Date: Tue, 17 May 2022 15:20:25 +0000
Message-ID: <173410.patch.f820044594a7@nixpkgs.nixlore.dev>
In-Reply-To: <173410@nixpkgs.nixlore.dev>
References: <173410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173410/commits/f820044594a7399d98f67adbe908535cb59f2c7b
X-GitHub-Login: jali-clarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backup services are expected to have a finite lifetime and
terminate (either successfully or with failure) on completion.
We should therefore explicitly mark them as `oneshot`s.
---
 nixos/modules/services/backup/borgbackup.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 4c9ddfe4674b..64be0e6b2aec 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -82,6 +82,7 @@ let
       ];
       script = mkBackupScript cfg;
       serviceConfig = {
+        Type = "oneshot";
         User = cfg.user;
         Group = cfg.group;
         # Only run when no other process is using CPU or disk
