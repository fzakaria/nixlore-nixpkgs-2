From: "SCOTT-HAMILTON" <sgn.hamilton+github@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/37] pkgsStatic.udev: use libudev-zero instead of systemd's udev
Date: Sun, 29 Aug 2021 17:59:49 +0000
Message-ID: <136107.patch.b2e737be377b@nixpkgs.nixlore.dev>
In-Reply-To: <136107@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107/commits/b2e737be377b461e3301721707cd3e875d61f82d
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/static.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 8d7a3df8983c..412bfdd2a013 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -196,6 +196,9 @@ in rec {
     buildInputs = (old.buildInputs or []) ++ [ zlib ];
   });
 
+  udev = super.libudev-zero;
+  systemdMinimal = udev;
+
   zlib = super.zlib.override {
     # Don’t use new stdenv zlib because
     # it doesn’t like the --disable-shared flag
