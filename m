From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: fix after #244449
Date: Fri, 21 Jul 2023 07:37:11 +0000
Message-ID: <244627.patch.f58e6874f3f0@nixpkgs.nixlore.dev>
In-Reply-To: <244627@nixpkgs.nixlore.dev>
References: <244627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244627/commits/f58e6874f3f06d4e5cdea58bec5da33f8b2f8ad3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 4941eb9a6eba..56ba85b76e6f 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -427,6 +427,7 @@ let
           # The test cannot access the network, so any packages we
           # need must be included in the VM.
           system.extraDependencies = with pkgs; [
+            bintools
             brotli
             brotli.dev
             brotli.lib
