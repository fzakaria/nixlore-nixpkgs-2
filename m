From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] xcbuild: exit with error if --find fails
Date: Tue, 06 Sep 2022 08:32:27 +0000
Message-ID: <189977.patch.2c2b799dba29@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977/commits/2c2b799dba29e6fca8fea3c3911a5291fff42b90
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xcbuild/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/xcbuild/wrapper.nix b/pkgs/development/tools/xcbuild/wrapper.nix
index cefda47cb5be..82b3d2910352 100644
--- a/pkgs/development/tools/xcbuild/wrapper.nix
+++ b/pkgs/development/tools/xcbuild/wrapper.nix
@@ -73,7 +73,7 @@ while [ $# -gt 0 ]; do
          --toolchain | -toolchain) shift ;;
          --find | -find | -f)
            shift
-           command -v $1 ;;
+           command -v $1 || exit 1 ;;
          --log | -log) ;; # noop
          --verbose | -verbose) ;; # noop
          --no-cache | -no-cache) ;; # noop
