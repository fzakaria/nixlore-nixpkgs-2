From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add ensureRoles option to ensureUsers
Date: Wed, 25 Oct 2023 17:09:35 +0000
Message-ID: <252071.c1779709007@nixpkgs.nixlore.dev>
In-Reply-To: <252071@nixpkgs.nixlore.dev>
References: <252071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252071#issuecomment-1779709007
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Unless you're abusing the syntax with ensureRoles = ["CREATE"] expanding to GRANT CREATE TO ${user})?

This is a good point. I guess I was too focused on the user vs role thing that I missed we have a third entity that's relevant here, permissions :facepalm: That's kinda embarassing and I'm very sorry for that.

Also unless I'm missing something that wouldn't even be sufficient, you'd have to commit crimes like `ensureRoles = [ "CREATE ON  SCHEMA public"];` (caution: untested!) 

This means that

* I'm against the idea of this PR. The sole reason why I was OK with adding another `ensure*`-option is to fix an immediate issue.
* I see effectively two choices (short of dropping these options alltogether):
  * Make it possible to declare db ownership in `ensureUsers` and force everybody to use that.
  * Something like

```diff
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 2d4ef0563182..f3fbabfab5a0 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -559,7 +559,10 @@ in
                 let
                   userPermissions = concatStringsSep "\n"
                     (mapAttrsToList
-                      (database: permission: ''$PSQL -tAc 'GRANT ${permission} ON ${database} TO "${user.name}"' '')
+                      (database: permission: ''
+                        $PSQL -tAc 'GRANT ${permission} ON ${database} TO "${user.name}"'
+                        $PSQL -U postgres -d wiki -tAc 'GRANT CREATE ON SCHEMA public TO "${user.name}"'
+                      '')
                       user.ensurePermissions
                     ); 
```

  though we'd need a way to determine the database here properly (I hardcoded it to fix the `wiki-js` test which I just used as an example).
