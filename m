From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polaris-web: fix breakage due to nodejs v16->v18 upgrade
Date: Sat, 24 Sep 2022 19:52:40 +0000
Message-ID: <192817.patch.6fbc9b6f93ea@nixpkgs.nixlore.dev>
In-Reply-To: <192817@nixpkgs.nixlore.dev>
References: <192817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192817/commits/6fbc9b6f93ea492cd5a9ea12fc26c51b5a03decc
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really should be fixed upstream, but this will
have to suffice in the meanwhile.
---
 pkgs/servers/polaris/web.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/polaris/web.nix b/pkgs/servers/polaris/web.nix
index b2d6d6de9fad..4ef4f90ead6f 100644
--- a/pkgs/servers/polaris/web.nix
+++ b/pkgs/servers/polaris/web.nix
@@ -51,6 +51,9 @@ stdenv.mkDerivation rec {
 
       export PATH="${nodeDependencies}/bin:${nodejs}/bin:$PATH"
 
+      # https://github.com/parcel-bundler/parcel/issues/8005
+      export NODE_OPTIONS=--no-experimental-fetch
+
       ln -s ${nodeDependencies}/lib/node_modules .
       npm run production
 
