From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] make-bootstrap-tools.nix: follow libgcc_s symlink
Date: Sat, 07 Jan 2023 11:27:13 +0000
Message-ID: <209459.patch.8841434a9051@nixpkgs.nixlore.dev>
In-Reply-To: <209459@nixpkgs.nixlore.dev>
References: <209459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209459/commits/8841434a9051b500854623507d39e48924b01091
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
