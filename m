From: "William Carroll" <wpcarro@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/self-deploy: consume self-deploy's startAt attribute
Date: Thu, 03 Feb 2022 19:35:20 +0000
Message-ID: <158026.patch.436c6834ba18@nixpkgs.nixlore.dev>
In-Reply-To: <158026@nixpkgs.nixlore.dev>
References: <158026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158026/commits/436c6834ba189ff76345e5586603a64dc95a1aee
X-GitHub-Login: wpcarro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As #157879 points-out, this attribute appears unused.

Fixes #157879
---
 nixos/modules/services/system/self-deploy.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index 33d15e08f4aa..6224c8f748e9 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -128,6 +128,8 @@ in
     systemd.services.self-deploy = {
       wantedBy = [ "multi-user.target" ];
 
+      startAt = cfg.startAt;
+
       requires = lib.mkIf (!(isPathType cfg.repository)) [ "network-online.target" ];
 
       environment.GIT_SSH_COMMAND = lib.mkIf (!(isNull cfg.sshKeyFile))
