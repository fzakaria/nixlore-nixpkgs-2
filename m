From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mmc-utils: enable parallel building
Date: Thu, 09 Jun 2022 11:25:29 +0000
Message-ID: <177016.patch.63cf2a01101b@nixpkgs.nixlore.dev>
In-Reply-To: <177016@nixpkgs.nixlore.dev>
References: <177016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177016/commits/63cf2a01101b66d2bf9b01121a4df2f6fa82ffd5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build tested at -j4.
---
 pkgs/os-specific/linux/mmc-utils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/mmc-utils/default.nix b/pkgs/os-specific/linux/mmc-utils/default.nix
index 304b10879d5e..ee0091b0113d 100644
--- a/pkgs/os-specific/linux/mmc-utils/default.nix
+++ b/pkgs/os-specific/linux/mmc-utils/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation {
     cp man/mmc.1 $out/share/man/man1/
   '';
 
+  enableParallelBuilding = true;
+
   passthru.updateScript = unstableGitUpdater {
     url = "https://git.kernel.org/pub/scm/utils/mmc/mmc-utils.git";
   };
