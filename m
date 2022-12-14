From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] electrum-ltc: mark broken
Date: Wed, 14 Dec 2022 23:09:28 +0000
Message-ID: <206150.patch.9fe9ae484a93@nixpkgs.nixlore.dev>
In-Reply-To: <206150@nixpkgs.nixlore.dev>
References: <206150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206150/commits/9fe9ae484a93b71193f74c753692923c14559135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/ltc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/electrum/ltc.nix b/pkgs/applications/misc/electrum/ltc.nix
index abb88796ddd0..b4fd61c21aa5 100644
--- a/pkgs/applications/misc/electrum/ltc.nix
+++ b/pkgs/applications/misc/electrum/ltc.nix
@@ -134,5 +134,7 @@ python3.pkgs.buildPythonApplication {
     license = licenses.mit;
     platforms = platforms.all;
     maintainers = with maintainers; [ lourkeur ];
+    # requires libsecp256k1 < 0.2.0
+    broken = true;
   };
 }
