From: "Wei Tang" <wei@pacna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-confinement: remove unused rootName
Date: Fri, 20 Jan 2023 21:39:29 +0000
Message-ID: <211830.patch.ec8d74d58a21@nixpkgs.nixlore.dev>
In-Reply-To: <211830@nixpkgs.nixlore.dev>
References: <211830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211830/commits/ec8d74d58a215a75f062a0d9f7b2e6437d1bce30
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/systemd-confinement.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
index be04741f4d06..cdf6c22ef1b6 100644
--- a/nixos/modules/security/systemd-confinement.nix
+++ b/nixos/modules/security/systemd-confinement.nix
@@ -94,7 +94,6 @@ in {
       };
 
       config = let
-        rootName = "${mkPathSafeName name}-chroot";
         inherit (config.confinement) binSh fullUnit;
         wantsAPIVFS = lib.mkDefault (config.confinement.mode == "full-apivfs");
       in lib.mkIf config.confinement.enable {
