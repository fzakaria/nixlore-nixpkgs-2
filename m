From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_latest-libre: fix build
Date: Sun, 17 Oct 2021 08:10:59 +0000
Message-ID: <141952.patch.19cf1f8e6cb4@nixpkgs.nixlore.dev>
In-Reply-To: <141952@nixpkgs.nixlore.dev>
References: <141952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141952/commits/19cf1f8e6cb43517a75a49fb975f894d250d344b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as if the `modDirVersion` is only called `{version}-gnu1` for
all Linux versions <5.14[1].

[1] https://web.archive.org/web/20211008193807/https://linux-libre.fsfla.org/pub/linux-libre/releases/
---
 pkgs/os-specific/linux/kernel/linux-libre.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
index 8ee8c663b3b5..a4795c1f232e 100644
--- a/pkgs/os-specific/linux/kernel/linux-libre.nix
+++ b/pkgs/os-specific/linux/kernel/linux-libre.nix
@@ -14,9 +14,11 @@ let
   minor = lib.versions.minor linux.modDirVersion;
   patch = lib.versions.patch linux.modDirVersion;
 
+  suffix = "gnu${lib.optionalString (!(lib.versionAtLeast linux.modDirVersion "5.14")) "1"}";
+
 in linux.override {
   argsOverride = {
-    modDirVersion = "${linux.modDirVersion}-gnu1";
+    modDirVersion = "${linux.modDirVersion}-${suffix}";
     isLibre = true;
 
     src = stdenv.mkDerivation {
