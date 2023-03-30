From: "wzy" <32936898+Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapper: fix #213993, add shell completions
Date: Thu, 30 Mar 2023 07:06:22 +0000
Message-ID: <223871.patch.cd33dd35b8aa@nixpkgs.nixlore.dev>
In-Reply-To: <223871@nixpkgs.nixlore.dev>
References: <223871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223871/commits/cd33dd35b8aa8b08fada305574369a56276e607a
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/snapper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/snapper/default.nix b/pkgs/tools/misc/snapper/default.nix
index 2a32690c1d2a..74cd0d48d5fc 100644
--- a/pkgs/tools/misc/snapper/default.nix
+++ b/pkgs/tools/misc/snapper/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = "-I${libxml2.dev}/include/libxml2";
 
   postInstall = ''
+    make -C scripts install-data-local
     rm -r $out/etc/cron.*
     patchShebangs $out/lib/zypp/plugins/commit/*
     for file in \
