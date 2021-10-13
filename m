From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] remove quotes for kebab-case settings
Date: Wed, 13 Oct 2021 18:22:17 +0000
Message-ID: <141549.patch.6bbf3b6e0a04@nixpkgs.nixlore.dev>
In-Reply-To: <141549@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549/commits/6bbf3b6e0a04b1cdc646ca7db710df32c9eafd5d
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index cdb693c3c543..045f05435aed 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -233,9 +233,9 @@ in
       virtualisation.docker.daemon.settings = {
         group = "docker";
         hosts = [ "fd://" ];
-        "log-driver" = cfg.logDriver;
-        "storage-driver" = mkIf (cfg.storageDriver != null) cfg.storageDriver;
-        "live-restore" = cfg.liveRestore;
+        log-driver = cfg.logDriver;
+        storage-driver = mkIf (cfg.storageDriver != null) cfg.storageDriver;
+        live-restore = cfg.liveRestore;
         runtimes = mkIf cfg.enableNvidia {
           nvidia = {
             path = "${pkgs.nvidia-docker}/bin/nvidia-container-runtime";
