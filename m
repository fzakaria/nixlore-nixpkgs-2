From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] brickd: fix build w/ glibc-2.38
Date: Sat, 05 Aug 2023 21:36:08 +0000
Message-ID: <247401.patch.b6a5be458459@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401/commits/b6a5be45845957d766997a9cf1b18fec2b0868f1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since glibc-2.38[1], `strcasestr(3)` is available by default, not just
when using _GNU_SOURCE. This means that the check whether this function
is available in `brickd`'s build is bogus now since it bases this
decision on __APPLE__ and _GNU_SOURCE rather than __GLIBC__.

Failing Hydra build: https://hydra.nixos.org/build/230504252

[1] upstream commit 30e3ca78f92be44f46851557f54b47e789bd3416
---
 pkgs/servers/brickd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/brickd/default.nix b/pkgs/servers/brickd/default.nix
index 3977521a6f52..d3cf54114c3b 100644
--- a/pkgs/servers/brickd/default.nix
+++ b/pkgs/servers/brickd/default.nix
@@ -30,10 +30,11 @@ stdenv.mkDerivation {
   '';
 
   buildPhase = ''
-    export
     # build the brickd binary
     mkdir src/daemonlib
     cp -r ${daemonlib}/* src/daemonlib
+    substituteInPlace src/daemonlib/utils.{c,h} \
+      --replace "_GNU_SOURCE" "__GLIBC__"
     cd src/brickd
     make
 
