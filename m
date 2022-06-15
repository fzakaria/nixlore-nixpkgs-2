From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tdesktop: build with vendored xxhash for now
Date: Wed, 15 Jun 2022 11:22:33 +0000
Message-ID: <177750.patch.a0f66ae380ac@nixpkgs.nixlore.dev>
In-Reply-To: <177750@nixpkgs.nixlore.dev>
References: <177750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177750/commits/a0f66ae380acbf20d44aae88b6f7271398ce42ab
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build system seems to get confused by the system xxhash since https://github.com/NixOS/nixpkgs/pull/163279
---
 .../instant-messengers/telegram/tdesktop/default.nix           | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
index f871b610a41a..3f0948534b33 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
@@ -120,7 +120,8 @@ env.mkDerivation rec {
     gtk3
     libdbusmenu
     lz4
-    xxHash
+    # FIXME: does not build with system xxHash since https://github.com/NixOS/nixpkgs/pull/163279
+    # xxHash
     ffmpeg
     openalSoft
     minizip
