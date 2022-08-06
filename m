From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: backport binutils-2.39 support
Date: Sat, 06 Aug 2022 15:29:22 +0000
Message-ID: <185425.patch.97ef39ce7618@nixpkgs.nixlore.dev>
In-Reply-To: <185425@nixpkgs.nixlore.dev>
References: <185425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185425/commits/97ef39ce76189cd968c83dbaa21632be83c55d38
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change systemd fails to link `systemd-boot.efi` as:

    FAILED: src/boot/efi/linuxx64.elf.stub
    gcc -o src/boot/efi/linuxx64.elf.stub ... -Wl,--fatal-warnings ...
    ld.bfd: warning: ...-gnu-efi-3.0.14/lib/crt0-efi-x86_64.o: missing .note.GNU-stack section implies executable stack
    ld.bfd: NOTE: This behaviour is deprecated and will be removed in a future version of the linker
    collect2: error: ld returned 1 exit status
---
 pkgs/os-specific/linux/systemd/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 348f0e11342e..d355ad9d0149 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -170,6 +170,14 @@ stdenv.mkDerivation {
     ./0015-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
     ./0016-pkg-config-derive-prefix-from-prefix.patch
     ./0017-inherit-systemd-environment-when-calling-generators.patch
+
+    # Pull pending backport for binutils-2.39 support:
+    #   https://github.com/systemd/systemd-stable/pull/214
+    (fetchpatch {
+      name = "binutils-2.39";
+      url = "https://github.com/systemd/systemd-stable/commit/90649cc6c6fcee8ba9be1ed6ad7e0387afc555ae.patch";
+      sha256 = "0w1fa7as9az6adbrpcdwix9zp951692r7ffk6442ngbqslf1qn4n";
+    })
   ] ++ lib.optional stdenv.hostPlatform.isMusl (
     let
       oe-core = fetchzip {
