From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/installer: fix after #244449
Date: Thu, 20 Jul 2023 22:45:12 +0000
Message-ID: <244588.patch.fb8c7d063112@nixpkgs.nixlore.dev>
In-Reply-To: <244588@nixpkgs.nixlore.dev>
References: <244588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244588/commits/fb8c7d06311270d383e4e5bdf01fc6510ad506d7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f58e6874f3f06d4e5cdea58bec5da33f8b2f8ad3)
---
 nixos/tests/installer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index dac6906762a4..590988d95986 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -422,6 +422,7 @@ let
           # The test cannot access the network, so any packages we
           # need must be included in the VM.
           system.extraDependencies = with pkgs; [
+            bintools
             brotli
             brotli.dev
             brotli.lib
