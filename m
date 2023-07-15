From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyabc: mark broken
Date: Sat, 15 Jul 2023 00:27:36 +0000
Message-ID: <243561.patch.0dfa4bce8ce4@nixpkgs.nixlore.dev>
In-Reply-To: <243561@nixpkgs.nixlore.dev>
References: <243561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243561/commits/0dfa4bce8ce41fde1e4feb1e863177f72654c3f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EasyABC is incompatible with our version of wxPython:

    TypeError: MenuItem(): argument 2 has unexpected type 'int'
---
 pkgs/applications/audio/easyabc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/easyabc/default.nix b/pkgs/applications/audio/easyabc/default.nix
index 9f45d0452413..2690c4c0c92e 100644
--- a/pkgs/applications/audio/easyabc/default.nix
+++ b/pkgs/applications/audio/easyabc/default.nix
@@ -61,5 +61,6 @@ python39.pkgs.buildPythonApplication {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ mausch ];
+    broken = true;  # TypeError: MenuItem(): argument 2 has unexpected type 'int'
   };
 }
