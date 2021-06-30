From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.perf: fix build for 5.13
Date: Wed, 30 Jun 2021 15:42:04 +0000
Message-ID: <128788.patch.cba629ef4190@nixpkgs.nixlore.dev>
In-Reply-To: <128788@nixpkgs.nixlore.dev>
References: <128788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128788/commits/cba629ef41903cbc078e7de1fdcfd993823f0d99
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/perf.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
index ae27839c8cd3..cc335aec4c8f 100644
--- a/pkgs/os-specific/linux/kernel/perf.nix
+++ b/pkgs/os-specific/linux/kernel/perf.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation {
 
   postPatch = ''
     patchShebangs scripts/bpf_helpers_doc.py
+    patchShebangs scripts/bpf_doc.py
   '';
 
   doCheck = false; # requires "sparse"
