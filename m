From: "MidAutumnMoon" <me@418.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pam: fix enableKwallet used with TUI greeter
Date: Wed, 08 Mar 2023 04:11:08 +0000
Message-ID: <220098.patch.ca755f1ed74d@nixpkgs.nixlore.dev>
In-Reply-To: <220098@nixpkgs.nixlore.dev>
References: <220098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220098/commits/ca755f1ed74d16387c2832546a0b0b8fded40047
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PAM module gained support for kwallet integration after this[1]
commit, while the upstream decided to check for graphical session[2]
few months later, which then breaks the ability to unlock kwallet for
TUI greeter (e.g. greetd + tuigreet[3]).

Adding "force_run" parameter to pam_kwallet5.so fixes this issue.

[1]: https://github.com/NixOS/nixpkgs/commit/463e90273fba176931d58e633707106c8f11d23a
[2]: https://phabricator.kde.org/D7125
[3]: https://wiki.archlinux.org/title/Greetd#tuigreet
---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 4224722f8792..d3f5125a1bc6 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -719,7 +719,7 @@ let
             session optional ${pkgs.apparmor-pam}/lib/security/pam_apparmor.so order=user,group,default debug
           '' +
           optionalString (cfg.enableKwallet) ''
-            session optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5
+            session optional ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.plasma5Packages.kwallet.bin}/bin/kwalletd5 force_run
           '' +
           optionalString (cfg.enableGnomeKeyring) ''
             session optional ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so auto_start
