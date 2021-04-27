From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] qemu: re-enable stack protection
Date: Tue, 27 Apr 2021 21:00:39 +0000
Message-ID: <120935.patch.2c36bd6eed5b@nixpkgs.nixlore.dev>
In-Reply-To: <120935@nixpkgs.nixlore.dev>
References: <120935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120935/commits/2c36bd6eed5bde3ed62965c8e4e7c499fffa411b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5e259952953 ("qemu: 2.6.1 -> 2.7.0") added this, because the QEMU
build failed without it.  That's no longer the case, so we can bring
back stack protection.

(cherry picked from commit 8f0bd879da6142aed53c544b9354c090206e07be)
---
 pkgs/applications/virtualization/qemu/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 897e521c2837..b349251554cc 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -96,8 +96,6 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  hardeningDisable = [ "stackprotector" ];
-
   preConfigure = ''
     unset CPP # intereferes with dependency calculation
     # this script isn't marked as executable b/c it's indirectly used by meson. Needed to patch its shebang
