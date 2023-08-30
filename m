From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/sudo: Guard against `security.sudo.package = pkgs.sudo-rs;`
Date: Wed, 30 Aug 2023 18:50:59 +0000
Message-ID: <252418.patch.9fc2f69d192a@nixpkgs.nixlore.dev>
In-Reply-To: <252418@nixpkgs.nixlore.dev>
References: <252418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252418/commits/9fc2f69d192a9a1a7fab7df0f749c7660cb83854
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not unlikely to happen, given the enthusiasm shown by some users,
but we are not there yet, and this will save them from breaking their system.
---
 nixos/modules/security/sudo.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index 9ac91bd0d3686..d225442773c69 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -192,6 +192,10 @@ in
   ###### implementation
 
   config = mkIf cfg.enable {
+    assertions = [
+      { assertion = cfg.package.pname != "sudo-rs";
+        message = "The NixOS `sudo` module does not work with `sudo-rs` yet."; }
+    ];
 
     # We `mkOrder 600` so that the default rule shows up first, but there is
     # still enough room for a user to `mkBefore` it.
