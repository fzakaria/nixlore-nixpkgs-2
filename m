From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_060/100]_systemd:_mark_that_libbpf_requires_clang_?= =?utf-8?q?=E2=89=A5_10?=
Date: Tue, 13 Sep 2022 11:15:30 +0000
Message-ID: <191060.patch.926ad2fffc10@nixpkgs.nixlore.dev>
In-Reply-To: <191060@nixpkgs.nixlore.dev>
References: <191060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191060/commits/926ad2fffc1062b46ed47b5195c1563229c2ffa0
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 9ccebdff2e06..5e5a758f302a 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -85,7 +85,7 @@
 , withHostnamed ? true
 , withHwdb ? true
 , withImportd ? !stdenv.hostPlatform.isMusl
-, withLibBPF ? true
+, withLibBPF ? lib.versionAtLeast llvmPackages.clang.version "10.0"
 , withLocaled ? true
 , withLogind ? true
 , withMachined ? true
