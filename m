From: "john bargman" <darthpjb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] reduced additional paths to match @4z3 's original code
Date: Mon, 08 Mar 2021 04:35:35 +0000
Message-ID: <115379.patch.91e58fcfe81c@nixpkgs.nixlore.dev>
In-Reply-To: <115379@nixpkgs.nixlore.dev>
References: <115379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115379/commits/91e58fcfe81c205c92c07590c27c09bf5c1ff157
X-GitHub-Login: DarthPJB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 27c5e4220880..e482e5721a61 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -562,7 +562,7 @@ in {
           ${./update-users-groups.pl} ${spec}
       '';
 
-    # for backwards compatibility
+    # for backwards
     system.activationScripts.groups = stringAfter [ "users" ] "";
 
     # Install all the user shells
@@ -580,7 +580,7 @@ in {
 
     environment.profiles = [ "$HOME/.nix-profile" ]
       ++ map (user: "/etc/profiles/per-user/${user.name}")
-      (builtins.attrValues cfg.users);
+      (builtins.attrValues (filterAttrs (_: u: u.packages != []) cfg.users));
 
     assertions = [
       { assertion = !cfg.enforceIdUniqueness || (uidsAreUnique && gidsAreUnique);
