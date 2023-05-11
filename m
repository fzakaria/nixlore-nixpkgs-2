From: =?utf-8?q?Micha=C5=82_Mieszczak?= <michal@mieszczak.com.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calico-*: Set platforms to Linux only
Date: Thu, 11 May 2023 22:13:53 +0000
Message-ID: <231368.patch.27d23bace970@nixpkgs.nixlore.dev>
In-Reply-To: <231368@nixpkgs.nixlore.dev>
References: <231368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231368/commits/27d23bace970e86869f2d70a9582a8be9a2bc3cc
X-GitHub-Login: LongerHV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/calico/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/calico/default.nix b/pkgs/applications/networking/cluster/calico/default.nix
index b00309fd36cb..a4cc193a8814 100644
--- a/pkgs/applications/networking/cluster/calico/default.nix
+++ b/pkgs/applications/networking/cluster/calico/default.nix
@@ -23,6 +23,7 @@ builtins.mapAttrs (pname: { doCheck ? true, mainProgram ? pname, subPackages }:
     description = "Cloud native networking and network security";
     license = licenses.asl20;
     maintainers = with maintainers; [ urandom ];
+    platforms = platforms.linux;
     inherit mainProgram;
   };
 }) {
