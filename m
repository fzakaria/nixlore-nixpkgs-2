From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipfs: add pinContentIDList option
Date: Mon, 22 Nov 2021 21:35:15 +0000
Message-ID: <147050.patch.a69183c464d3@nixpkgs.nixlore.dev>
In-Reply-To: <147050@nixpkgs.nixlore.dev>
References: <147050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147050/commits/a69183c464d3286dfd07de0e85530ca2449541a1
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an option which can be used to pin IPFS content addresses in
your config like this. It will run as a postStart script in systemd if
defined, and fork each address into a different ipfs pin add command.

{
  services.ipfs = {
    enable = true;
    pinContentIDList =
      [
        "QmZDxxRPzphMW2GUxGjCxSobb8AsLR8QkdtqjyyJLYwGzG" # A thing
        "QmaeyL9m2gWA9yzDsSsACVua529qdJipZQ27K25USHxVRB" # Another thing
      ];
  };
}

Co-authored-by: Aaron Andersen <aaron@fosslib.net>
---
 .../services/network-filesystems/ipfs.nix     | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
index 36b72ca48b2c..1f67cd8b86f3 100644
--- a/nixos/modules/services/network-filesystems/ipfs.nix
+++ b/nixos/modules/services/network-filesystems/ipfs.nix
@@ -194,6 +194,12 @@ in
         description = "Whether to use socket activation to start IPFS when needed.";
       };
 
+      pinContentIDList = mkOption {
+        type = with types; listOf str;
+        default = [];
+        description = "List of Content Address IDs to pin at startup of the IPFS service.";
+      };
+
     };
   };
 
@@ -236,7 +242,18 @@ in
 
     systemd.packages = [ cfg.package ];
 
-    systemd.services.ipfs = {
+    systemd.services.ipfs =
+    {
+      # This postStart is a function that generates a multiline string like this:
+      #
+      # ipfs pin add x &
+      # ipfs pin add y &
+      #
+      # Where x and y are the elements of the user's pinContentIDList. This is
+      # then used in the postStart script for IPFS. This means content is pinned
+      # declaratively when IPFS starts, rather than having to execute the
+      # command `ipfs pin x` manually as a user.
+      postStart = lib.concatMapStringsSep "\n" (x: "ipfs pin add ${x} &") cfgpinContentIDList;
       path = [ "/run/wrappers" cfg.package ];
       environment.IPFS_PATH = cfg.dataDir;
 
