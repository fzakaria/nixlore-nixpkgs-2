From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/35] minimal-bootstrap: rebase onto master
Date: Mon, 24 Apr 2023 05:08:22 +0000
Message-ID: <227914.patch.c0566f82e504@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/c0566f82e5048aa00c54e99944c7b8ef4b38fd8a
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/stage0-posix/utils.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
index 62a247a53551..239d17e4fbc8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/utils.nix
@@ -17,8 +17,8 @@ rec {
   derivationWithMeta = attrs:
     let
       passthru = attrs.passthru or {};
-      validity = checkMeta { inherit attrs; };
-      inherit (validity) meta;
+      validity = checkMeta.assertValidity { inherit meta attrs; };
+      meta = checkMeta.commonMeta { inherit validity attrs; };
     in
     lib.extendDerivation
       validity.handled
