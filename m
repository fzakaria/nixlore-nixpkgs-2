From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Improve changes but didn't help
Date: Mon, 19 Jul 2021 18:38:47 +0000
Message-ID: <130652.patch.7f71ea1dd346@nixpkgs.nixlore.dev>
In-Reply-To: <130652@nixpkgs.nixlore.dev>
References: <130652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130652/commits/7f71ea1dd346d420ee959e02faeeaf2d780726c2
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/1password-gui.nix      | 19 +++++++++++++++----
 .../misc/1password-gui/default.nix            |  5 ++++-
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/programs/1password-gui.nix b/nixos/modules/programs/1password-gui.nix
index a3d3e46e0b9d..1d62cf775c04 100644
--- a/nixos/modules/programs/1password-gui.nix
+++ b/nixos/modules/programs/1password-gui.nix
@@ -33,12 +33,23 @@ in
         };*/
 
         _1password-keyring-helper = {
-          #source = "${pkgs._1password-gui.out}/share/1password/1Password-KeyringHelper";
-          source = "${pkgs._1password-gui.out}/share/1password/1Password-KeyringHelper2";
+          # source = "${pkgs._1password-gui.out}/share/1password/1Password-KeyringHelper";
+          source = "${pkgs._1password-gui.out}/share/1password/1Password-KeyringHelper-Real";
           owner = "root";
           group = "onepassword";
-          permissions = "u+rxs,g+rxs,o+rx";
-          capabilities = "cap_setpcap+ep";
+          # permissions = "u+rxs,g+rxs,o+rx";
+          # capabilities = "cap_setpcap+ep";
+          setuid = true;
+        };
+
+        _1password-browser-support = {
+          # source = "${pkgs._1password-gui.out}/share/1password/1Password-BrowserSupport";
+          source = "${pkgs._1password-gui.out}/share/1password/1Password-BrowserSupport-Real";
+          owner = "root";
+          group = "onepassword";
+          # permissions = "u+rxs,g+rxs,o+rx";
+          # capabilities = "cap_setpcap+ep";
+          setuid = true;
         };
       };
     };
diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index a2c8176a0491..b248b40b8249 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -108,9 +108,12 @@ stdenv.mkDerivation rec {
         --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
         --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
 
-      mv $out/share/1password/1Password-KeyringHelper $out/share/1password/1Password-KeyringHelper2
+      mv $out/share/1password/1Password-KeyringHelper $out/share/1password/1Password-KeyringHelper-Real
       ln -sf /run/wrappers/bin/_1password-keyring-helper $out/share/1password/1Password-KeyringHelper
 
+      mv $out/share/1password/1Password-BrowserSupport $out/share/1password/1Password-BrowserSupport-Real
+      ln -sf /run/wrappers/bin/_1password-browser-support $out/share/1password/1Password-BrowserSupport
+
       install -D -m0644 com.1password.1Password.policy \
         $out/share/polkit-1/actions/com.1password.1Password.policy
 
