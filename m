From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kuma-cp: mark broken because vendor isn't recreateable
Date: Mon, 24 Jul 2023 09:21:00 +0000
Message-ID: <245159.patch.c85b3a0e55a8@nixpkgs.nixlore.dev>
In-Reply-To: <245159@nixpkgs.nixlore.dev>
References: <245159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245159/commits/c85b3a0e55a89854934d22c1971beb9150d3737d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kuma/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
index 20bba7d405dc..3abdda36013f 100644
--- a/pkgs/applications/networking/cluster/kuma/default.nix
+++ b/pkgs/applications/networking/cluster/kuma/default.nix
@@ -61,5 +61,6 @@ buildGoModule rec {
     homepage = "https://kuma.io/";
     license = licenses.asl20;
     maintainers = with maintainers; [ zbioe ];
+    broken = true; # vendor isn't reproducible with go > 1.20: nix-build -A kuma-cp.go-modules --check
   };
 }
