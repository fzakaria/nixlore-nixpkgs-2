From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hydra: don't create home of hydra
Date: Fri, 29 Jan 2021 08:37:12 +0000
Message-ID: <111134.patch.f62d184de2a8@nixpkgs.nixlore.dev>
In-Reply-To: <111134@nixpkgs.nixlore.dev>
References: <111134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111134/commits/f62d184de2a87108e7c7d0f8015c74205aec5c6b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hydra-init is doing 750 on /var/lib/hydra,
while create-users-groups does 700.
There are cases where hydra-init is not restarted after
create-users-groups runs, causing hydra services like the queue runner
to fail.
---
 nixos/modules/services/continuous-integration/hydra/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 252ca17006da..98e791797a75 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -231,7 +231,6 @@ in
     users.users.hydra =
       { description = "Hydra";
         group = "hydra";
-        createHome = true;
         home = baseDir;
         useDefaultShell = true;
         uid = config.ids.uids.hydra;
