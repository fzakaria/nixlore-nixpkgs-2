From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linkFarm: make last entry win in case of list repeats
Date: Tue, 15 Nov 2022 16:46:57 +0000
Message-ID: <201342.patch.638259867754@nixpkgs.nixlore.dev>
In-Reply-To: <201342@nixpkgs.nixlore.dev>
References: <201342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201342/commits/6382598677548d5b483dce4ab380067cd91af6d2
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index f29027aa1c68..39c5787e3823 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -489,7 +489,8 @@ rec {
   let
     entries' =
       if (lib.isAttrs entries) then entries
-      else if (lib.isList entries) then lib.listToAttrs (map (x: lib.nameValuePair x.name x.path) entries)
+      # We do this foldl to have last-wins semantics in case of repeated entries
+      else if (lib.isList entries) then lib.foldl (a: b: a // { "${b.name}" = b.path; }) { } entries
       else throw "linkFarm entries must be either attrs or a list!";
 
     linkCommands = lib.mapAttrsToList (name: path: ''
