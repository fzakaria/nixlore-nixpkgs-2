From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] k2tf: mark broken because vendor isn't recreateable
Date: Mon, 24 Jul 2023 09:21:02 +0000
Message-ID: <245159.patch.f9a39d145abf@nixpkgs.nixlore.dev>
In-Reply-To: <245159@nixpkgs.nixlore.dev>
References: <245159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245159/commits/f9a39d145abf711179c4399335abf145d7dc33e2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/k2tf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/k2tf/default.nix b/pkgs/development/tools/misc/k2tf/default.nix
index e240834f2b4f..1a040a0bfee8 100644
--- a/pkgs/development/tools/misc/k2tf/default.nix
+++ b/pkgs/development/tools/misc/k2tf/default.nix
@@ -20,5 +20,6 @@ buildGoModule rec {
     homepage = "https://github.com/sl1pm4t/k2tf";
     license = licenses.mpl20;
     maintainers = [ maintainers.flokli ];
+    broken = true; # vendor isn't reproducible with go > 1.20: nix-build -A k2tf.go-modules --check
   };
 }
