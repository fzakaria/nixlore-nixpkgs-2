From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] nixos/sourcehut: use default from cfg
Date: Tue, 16 Feb 2021 00:38:38 +0000
Message-ID: <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/6d76ab1e4e9f74bd131a6655a7255f2ac265beb6
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sourcehut/git.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
index 05802ef6aa6e..99b9aec06123 100644
--- a/nixos/modules/services/misc/sourcehut/git.nix
+++ b/nixos/modules/services/misc/sourcehut/git.nix
@@ -151,7 +151,7 @@ in
 
     services.sourcehut.settings = {
       # URL git.sr.ht is being served at (protocol://domain)
-      "git.sr.ht".origin = mkDefault "http://git.sr.ht.local";
+      "git.sr.ht".origin = mkDefault "http://git.${cfg.originBase}";
       # Address and port to bind the debug server to
       "git.sr.ht".debug-host = mkDefault "0.0.0.0";
       "git.sr.ht".debug-port = mkDefault port;
@@ -172,7 +172,7 @@ in
       # Path to git repositories on disk
       "git.sr.ht".repos = mkDefault "/var/lib/git";
 
-      "git.sr.ht".outgoing-domain = mkDefault "http://git.sr.ht.local";
+      "git.sr.ht".outgoing-domain = mkDefault "http://git.${cfg.originBase}";
 
       # The authorized keys hook uses this to dispatch to various handlers
       # The format is a program to exec into as the key, and the user to match as the
