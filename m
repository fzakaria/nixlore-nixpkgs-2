From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/yubikey-touch-detector: enable user socket
Date: Wed, 13 Sep 2023 12:53:48 +0000
Message-ID: <254947.patch.8ace43ef5926@nixpkgs.nixlore.dev>
In-Reply-To: <254947@nixpkgs.nixlore.dev>
References: <254947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254947/commits/8ace43ef592624b3bfa8f3eedb9a92bcdb9ecb3b
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/yubikey-touch-detector.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/programs/yubikey-touch-detector.nix b/nixos/modules/programs/yubikey-touch-detector.nix
index d538f748c1f1..9a0d107f73c9 100644
--- a/nixos/modules/programs/yubikey-touch-detector.nix
+++ b/nixos/modules/programs/yubikey-touch-detector.nix
@@ -14,5 +14,8 @@ in {
       path = [ pkgs.gnupg ];
       wantedBy = [ "graphical-session.target" ];
     };
+    systemd.user.sockets.yubikey-touch-detector = {
+      wantedBy = [ "sockets.target" ];
+    };
   };
 }
