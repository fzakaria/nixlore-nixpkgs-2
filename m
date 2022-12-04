From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tmp: add a note to useTmpfs on potential issues
Date: Sun, 04 Dec 2022 20:56:03 +0000
Message-ID: <204534.patch.3a5de0e7258d@nixpkgs.nixlore.dev>
In-Reply-To: <204534@nixpkgs.nixlore.dev>
References: <204534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204534/commits/3a5de0e7258d249a36fc29f0bb2a55f40b211a45
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/tmp.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 3775f17d763a..fd16cd3fba42 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -36,6 +36,11 @@ in
         default = false;
         description = lib.mdDoc ''
            Whether to mount a tmpfs on {file}`/tmp` during boot.
+
+           ::: {.note}
+           Large Nix builds can fail if the mounted tmpfs is not large enough.
+           In such a case either increase the tmpfsSize or disable this option.
+           :::
         '';
       };
     };
