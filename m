From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system/activation: ShellCheck output files
Date: Thu, 09 Dec 2021 22:11:25 +0000
Message-ID: <149932.patch.cccc38111fdd@nixpkgs.nixlore.dev>
In-Reply-To: <149932@nixpkgs.nixlore.dev>
References: <149932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149932/commits/cccc38111fddb0ed35532a9a4b923cafc9b61be1
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/activation/top-level.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 501998fa399e..01410649cab0 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -56,7 +56,9 @@ let
       chmod u+x $out/activate $out/dry-activate
       unset activationScript dryActivationScript
       ${pkgs.stdenv.shell} -n $out/activate
+      ${pkgs.shellcheck}/bin/shellcheck "$out/activate"
       ${pkgs.stdenv.shell} -n $out/dry-activate
+      ${pkgs.shellcheck}/bin/shellcheck "$out/dry-activate"
 
       cp ${config.system.build.bootStage2} $out/init
       substituteInPlace $out/init --subst-var-by systemConfig $out
