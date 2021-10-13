From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] busybox: don't use musl on risc-v and sparc
Date: Wed, 13 Oct 2021 03:38:49 +0000
Message-ID: <141448.patch.6171d9eb0140@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/6171d9eb014086d4bedd071baef15438d4bed9bc
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/busybox/sandbox-shell.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/busybox/sandbox-shell.nix b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
index fa70e5f91d80..db329d05f733 100644
--- a/pkgs/os-specific/linux/busybox/sandbox-shell.nix
+++ b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
@@ -1,7 +1,8 @@
-{ busybox}:
+{ stdenv, busybox }:
 
 # Minimal shell for use as basic /bin/sh in sandbox builds
 busybox.override {
+  useMusl = (!stdenv.targetPlatform.isRiscV && !stdenv.targetPlatform.isSparc);
   enableStatic = true;
   enableMinimal = true;
   extraConfig = ''
