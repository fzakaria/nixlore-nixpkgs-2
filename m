From: "wzy" <32936898+Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapper: fix #213993, add shell completions
Date: Thu, 30 Mar 2023 08:01:29 +0000
Message-ID: <223881.patch.0232f996182f@nixpkgs.nixlore.dev>
In-Reply-To: <223881@nixpkgs.nixlore.dev>
References: <223881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223881/commits/0232f996182fa9fe22f1183f3d0180661bbdfafa
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/snapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/snapper/default.nix b/pkgs/tools/misc/snapper/default.nix
index b96aa7c39998..38b63f0fd05c 100644
--- a/pkgs/tools/misc/snapper/default.nix
+++ b/pkgs/tools/misc/snapper/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_COMPILE = "-I${libxml2.dev}/include/libxml2";
 
   postInstall = ''
+    make -C scripts install-data-local
     rm -r $out/etc/cron.*
     patchShebangs $out/lib/zypp/plugins/commit/*
     for file in \
