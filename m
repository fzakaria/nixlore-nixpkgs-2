From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] make-bootstrap-tools.nix: follow libgcc_s symlink
Date: Tue, 28 Mar 2023 21:33:45 +0000
Message-ID: <223634.patch.4b2dc7fce474@nixpkgs.nixlore.dev>
In-Reply-To: <223634@nixpkgs.nixlore.dev>
References: <223634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223634/commits/4b2dc7fce474721d09bf62d96b7a463d71872202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 3aa7f6a3df53..d95d0d3614ae 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -183,6 +183,10 @@ in with pkgs; rec {
             fi
         done
 
+        rm $out/lib/libgcc_s.so.1
+        cp $(readlink -f $out/lib/libgcc_s.so) $out/lib/libgcc_s.so.1
+        rm $out/lib/libgcc_s.so
+        ln -s libgcc_s.so.1 $out/lib/libgcc_s.so
         nuke-refs $out/bin/*
         nuke-refs $out/lib/*
         nuke-refs $out/lib/*/*
