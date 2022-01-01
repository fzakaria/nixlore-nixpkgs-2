From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] wlroots 0.15: change meta.platforms
Date: Sat, 01 Jan 2022 16:32:38 +0000
Message-ID: <153082.patch.f89d5dc3ca67@nixpkgs.nixlore.dev>
In-Reply-To: <153082@nixpkgs.nixlore.dev>
References: <153082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153082/commits/f89d5dc3ca670a01e483723bf34009ff5e49fafa
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wlroots runs whenever wayland runs. Nowadays Wayland is linux-only, however
there are some projects attempting to port it to other Unices. Therefore, it is
better to bind meta.platforms to Wayland.
---
 pkgs/development/libraries/wlroots/0.15.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/0.15.nix b/pkgs/development/libraries/wlroots/0.15.nix
index 3200244bf66e..a6c46f084ee7 100644
--- a/pkgs/development/libraries/wlroots/0.15.nix
+++ b/pkgs/development/libraries/wlroots/0.15.nix
@@ -94,8 +94,8 @@ stdenv.mkDerivation rec {
       compositor; or about 50,000 lines of code you were going to write anyway.
     '';
     changelog = "https://gitlab.freedesktop.org/wlroots/wlroots/-/tags/${version}";
-    license     = licenses.mit;
-    platforms   = platforms.linux;
+    license = licenses.mit;
     maintainers = with maintainers; [ primeos synthetica ];
+    inherit (wayland.meta) platforms;
   };
 }
