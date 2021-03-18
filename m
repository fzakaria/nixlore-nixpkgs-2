From: "vroad" <396351+vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dockerTools.streamLayeredImage: source $stdenv/setup before running fakeRootCommands
Date: Thu, 18 Mar 2021 14:26:50 +0000
Message-ID: <116749.patch.057c7a2d58d2@nixpkgs.nixlore.dev>
In-Reply-To: <116749@nixpkgs.nixlore.dev>
References: <116749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749/commits/057c7a2d58d28fc63c733728a591d7ecd30755ca
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index bf0b512fa1ea..7837406f8d46 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -776,7 +776,7 @@ rec {
           mkdir $out
 
           fakeroot bash -c '
-            set -e
+            source $stdenv/setup
             cd old_out
             eval "$fakeRootCommands"
             tar \
