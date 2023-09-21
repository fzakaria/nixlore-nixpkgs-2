From: "jzbor" <jzbor@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-coreutils-noprefix: init at 0.0.20
Date: Thu, 21 Sep 2023 15:09:48 +0000
Message-ID: <256510.patch.544a62c5a52f@nixpkgs.nixlore.dev>
In-Reply-To: <256510@nixpkgs.nixlore.dev>
References: <256510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256510/commits/544a62c5a52f970faa849cd3d20598c560d3e7fb
X-GitHub-Login: jzbor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cf0a108884c..a54037ada352 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7798,6 +7798,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  uutils-coreutils-noprefix = uutils-coreutils.override { prefix = null; };
+
   volctl = callPackage ../tools/audio/volctl { };
 
   volk = if (stdenv.isDarwin && stdenv.isAarch64) then
