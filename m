From: "Martin Wurm" <martin.wurm@mart-w.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/paperless-ng: fix #164615
Date: Thu, 17 Mar 2022 18:46:07 +0000
Message-ID: <164624.patch.fd2215b20c29@nixpkgs.nixlore.dev>
In-Reply-To: <164624@nixpkgs.nixlore.dev>
References: <164624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164624/commits/fd2215b20c295a5c914822599a50533439d39880
X-GitHub-Login: mart-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an exception to the `paperless-ng-server` service's
`SystemCallFilter` as the `mbind` syscall is needed when consuming a
document while having a classification model present.
---
 nixos/modules/services/misc/paperless-ng.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
index 44efc234a2b3..11e44f5ece57 100644
--- a/nixos/modules/services/misc/paperless-ng.nix
+++ b/nixos/modules/services/misc/paperless-ng.nix
@@ -214,6 +214,8 @@ in
         User = cfg.user;
         ExecStart = "${cfg.package}/bin/paperless-ng qcluster";
         Restart = "on-failure";
+        # The `mbind` syscall is needed for running the classifier.
+        SystemCallFilter = defaultServiceConfig.SystemCallFilter ++ [ "mbind" ];
       };
       environment = env;
       wantedBy = [ "multi-user.target" ];
