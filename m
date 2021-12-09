From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boot/systemd: ShellCheck output scripts
Date: Thu, 09 Dec 2021 22:17:28 +0000
Message-ID: <149933.patch.33ccf4a507f7@nixpkgs.nixlore.dev>
In-Reply-To: <149933@nixpkgs.nixlore.dev>
References: <149933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149933/commits/33ccf4a507f78959bf2a8d353bbebd4dbf04e79d
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 9dcf9eb769f8..12d6b8858c65 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -219,6 +219,9 @@ let
         # The derivation name is different from the script file name
         # to keep the script file name short to avoid cluttering logs.
         name = "unit-script-${scriptName}";
+        checkPhase = ''
+          ${pkgs.shellcheck}/bin/shellcheck "$out/bin/${scriptName}"
+        '';
       });
     in "${out}/bin/${scriptName}";
 
