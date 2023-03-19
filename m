From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftools: add debug info
Date: Sun, 19 Mar 2023 10:39:34 +0000
Message-ID: <222001.patch.3c5a44182517@nixpkgs.nixlore.dev>
In-Reply-To: <222001@nixpkgs.nixlore.dev>
References: <222001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222001/commits/3c5a44182517ac53979b620be5aeb6033a239cce
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bpftools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/bpftools/default.nix b/pkgs/os-specific/linux/bpftools/default.nix
index ef89ae404063..a23c4eb7b9e6 100644
--- a/pkgs/os-specific/linux/bpftools/default.nix
+++ b/pkgs/os-specific/linux/bpftools/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
 
   inherit (linuxHeaders) version src;
 
+  separateDebugInfo = true;
+
   patches = [
     # fix unknown type name '__vector128' on ppc64le
     ./include-asm-types-for-ppc64le.patch
