From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] edac-utils: remove sysv init script
Date: Sun, 28 May 2023 11:17:12 +0000
Message-ID: <234603.patch.a1408e6e217b@nixpkgs.nixlore.dev>
In-Reply-To: <234603@nixpkgs.nixlore.dev>
References: <234603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234603/commits/a1408e6e217bea84ce729f965436718d19fe6e90
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/edac-utils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/edac-utils/default.nix b/pkgs/os-specific/linux/edac-utils/default.nix
index 4b7133cba8b7..a30d21fefd80 100644
--- a/pkgs/os-specific/linux/edac-utils/default.nix
+++ b/pkgs/os-specific/linux/edac-utils/default.nix
@@ -37,6 +37,11 @@ stdenv.mkDerivation {
     "sysconfdir=\${out}/etc"
   ];
 
+  # SysV init script is not relevant.
+  postFixup = ''
+    rm -r $out/etc/init.d
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/grondo/edac-utils";
     description = "Handles the reporting of hardware-related memory errors";
