From: "Peter Zimmermann" <102699372+Peter015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change the regreet default command to run through dbus-run-session for faster startup time
Date: Fri, 24 Mar 2023 01:41:11 +0000
Message-ID: <222826.patch.9a63b0df9f77@nixpkgs.nixlore.dev>
In-Reply-To: <222826@nixpkgs.nixlore.dev>
References: <222826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222826/commits/9a63b0df9f7793ddab68b5c6c93b5b2fab25bf43
X-GitHub-Login: Peter015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make dbus command explicit
---
 nixos/modules/programs/regreet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index 89b93737f4a2..f6c750a45bf5 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -50,7 +50,7 @@ in
   config = lib.mkIf cfg.enable {
     services.greetd = {
       enable = lib.mkDefault true;
-      settings.default_session.command = lib.mkDefault "${lib.getExe pkgs.cage} -s -- ${lib.getExe cfg.package}";
+      settings.default_session.command = lib.mkDefault "${pkgs.dbus}/bin/dbus-run-session ${lib.getExe pkgs.cage} -s -- ${lib.getExe cfg.package}";
     };
 
     environment.etc = {
