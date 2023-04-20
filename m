From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/pipewire: exclude infinite loop test
Date: Thu, 20 Apr 2023 15:04:51 +0000
Message-ID: <227281.patch.eefccb4d4719@nixpkgs.nixlore.dev>
In-Reply-To: <227281@nixpkgs.nixlore.dev>
References: <227281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227281/commits/eefccb4d47195633f63dfa7d3a3c01c3fb86c5fe
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installed-tests/pipewire.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installed-tests/pipewire.nix b/nixos/tests/installed-tests/pipewire.nix
index b04265658fcf..13ac35628373 100644
--- a/nixos/tests/installed-tests/pipewire.nix
+++ b/nixos/tests/installed-tests/pipewire.nix
@@ -2,6 +2,7 @@
 
 makeInstalledTest {
   tested = pkgs.pipewire;
+  excludeTestRegex = "alsa-stress";
   testConfig = {
     hardware.pulseaudio.enable = false;
     services.pipewire = {
