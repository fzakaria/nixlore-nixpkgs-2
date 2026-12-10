From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub2: add patch for CVE-2026-92728
Date: Thu, 10 Dec 2026 08:30:11 +0000
Message-ID: <600231.patch.67b5efb23cf0@nixpkgs.nixlore.dev>
In-Reply-To: <600231@nixpkgs.nixlore.dev>
References: <600231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600231/commits/67b5efb23cf0282514f1f9509487621795eb8957
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210083011.kwzRMdjNhcT7jeND-4NHFPIwCZhdgAKWeaMYcZ9ma8c@z>

https://nvd.nist.gov/vuln/detail/CVE-2026-92728
https://gitlab.freedesktop.org/gnu-grub/grub/-/commit/9ed762f4d7d9b184dca478f7a16fc0c0eed501d0
Fixes #599405

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gr/grub2/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
index b6843569ccfa3..604583aa14d44 100644
--- a/pkgs/by-name/gr/grub2/package.nix
+++ b/pkgs/by-name/gr/grub2/package.nix
@@ -168,6 +168,12 @@ stdenv.mkDerivation rec {
         url = grubPatch "9922ed133c2c754ec9f37198da2b3e3e8a4fd5ff";
         hash = "sha256-V2vffDxL/qQ14YN5scc3CFPBFBWvkh57dc5/hWd/6F4=";
       })
+
+      (fetchpatch {
+        name = "CVE-2026-92728.patch";
+        url = grubPatch "9ed762f4d7d9b184dca478f7a16fc0c0eed501d0";
+        hash = "sha256-Afoc5ZILLnpvzWGR0SnprhP/ShfKL2hC25mWrcShaWc=";
+      })
     ];
 
   postPatch = ''
