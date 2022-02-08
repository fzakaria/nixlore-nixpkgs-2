From: "Xe Iaso" <me@christine.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cloud-init: fix trivial error that prevents deploy
Date: Tue, 08 Feb 2022 13:11:28 +0000
Message-ID: <158611.patch.1a417bc1dda2@nixpkgs.nixlore.dev>
In-Reply-To: <158611@nixpkgs.nixlore.dev>
References: <158611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158611/commits/1a417bc1dda28270baa23ddaa1aba15cdaf2a92f
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/cloud-init.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/cloud-init.nix b/nixos/modules/services/system/cloud-init.nix
index d05dfcfc42d8..8c6a6e294ebb 100644
--- a/nixos/modules/services/system/cloud-init.nix
+++ b/nixos/modules/services/system/cloud-init.nix
@@ -143,7 +143,7 @@ in
                   "sshd.service" "sshd-keygen.service" ];
         after = [ "network-online.target" "cloud-init-local.service" ];
         before = [ "sshd.service" "sshd-keygen.service" ];
-        requires = [ "network.target "];
+        requires = [ "network.target"];
         path = path;
         serviceConfig =
           { Type = "oneshot";
