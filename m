From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc: Force the source path to a string with context
Date: Sat, 04 Sep 2021 13:23:30 +0000
Message-ID: <136687.patch.8aa5e30ae1a9@nixpkgs.nixlore.dev>
In-Reply-To: <136687@nixpkgs.nixlore.dev>
References: <136687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136687/commits/8aa5e30ae1a95bc7a380ef049b51b1fe0802b7bf
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change we ensure that the source path is always within the nix
store if passed as a `path` type. This used to work until refactored in
eb7120d where the path was converted to a string (implicitly).

This caused previously working configurations that propagated files in
/etc/ with files from the local (build time) filesystem to break. They
did now contain the absolute path to the files on the build host.

This surfaced in the initrd-networking-sshd test case where the ssh key
wasn't deployed onto the hosts again. If we want to  intentionally
change this behavior we should provide an alternative, proper warnings
and a changelog entry.
---
 nixos/modules/system/etc/etc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 84468ea31f74..8189e7216b6e 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -55,7 +55,7 @@ let
     mkdir -p "$out/etc"
     ${concatMapStringsSep "\n" (etcEntry: escapeShellArgs [
       "makeEtcEntry"
-      etcEntry.source
+      "${etcEntry.source}"
       etcEntry.target
       etcEntry.mode
       etcEntry.user
