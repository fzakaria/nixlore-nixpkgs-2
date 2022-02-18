From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/input-remapper: document pkexec workaround in test
Date: Fri, 18 Feb 2022 21:58:11 +0000
Message-ID: <160777.patch.064362042091@nixpkgs.nixlore.dev>
In-Reply-To: <160777@nixpkgs.nixlore.dev>
References: <160777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160777/commits/064362042091a21a75a682d7d9d0811e0033f73b
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/input-remapper.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/input-remapper.nix b/nixos/tests/input-remapper.nix
index 8b9939617083..f692564caa57 100644
--- a/nixos/tests/input-remapper.nix
+++ b/nixos/tests/input-remapper.nix
@@ -18,7 +18,14 @@ import ./make-test-python.nix ({ pkgs, ... }:
         services.input-remapper.enable = true;
         users.users.sybil = { isNormalUser = true; group = "wheel"; };
         test-support.displayManager.auto.user = user.name;
-        # passwordless pkexec bodge
+        # workaround for pkexec not working in the test environment
+        # Error creating textual authentication agent:
+        #   Error opening current controlling terminal for the process (`/dev/tty'):
+        #   No such device or address
+        # passwordless pkexec with polkit module also doesn't work
+        # to allow the program to run, we replace pkexec with sudo
+        # and turn on passwordless sudo
+        # this is not correct in general but good enough for this test
         security.sudo = { enable = true; wheelNeedsPassword = false; };
         security.wrappers.pkexec = pkgs.lib.mkForce
           {
