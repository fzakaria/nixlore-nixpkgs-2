From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] hercules-ci-agent: remove deprecrated grub config
Date: Sun, 01 May 2022 15:25:47 +0000
Message-ID: <171149.patch.2a6af2e1a323@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/2a6af2e1a32315f4893f2461d5dfdd590c43b5be
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/hercules-ci-agent/default.nix   | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
index 00ae501e5348..98aca9ed6b47 100644
--- a/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
+++ b/pkgs/development/tools/continuous-integration/hercules-ci-agent/default.nix
@@ -23,7 +23,6 @@ in pkg.overrideAttrs (o: {
     passthru = o.passthru // {
       # Does not test the package, but evaluation of the related NixOS module.
       tests.nixos-minimal-config = nixos {
-        boot.loader.grub.enable = false;
         fileSystems."/".device = "bogus";
         services.hercules-ci-agent.enable = true;
       };
