From: "Georg Haas" <hax404foogit@hax404.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/deluge: fix test
Date: Sat, 19 Nov 2022 23:41:57 +0000
Message-ID: <201984.patch.f20402f8e3d8@nixpkgs.nixlore.dev>
In-Reply-To: <201984@nixpkgs.nixlore.dev>
References: <201984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201984/commits/f20402f8e3d8bd4c9ccf3c36718c9922d5c4d82d
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deluge-console always exits with code 1. This is known in https://dev.deluge-torrent.org/ticket/3291
---
 nixos/tests/deluge.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/deluge.nix b/nixos/tests/deluge.nix
index 0cd1d21870ad..e8945fdea003 100644
--- a/nixos/tests/deluge.nix
+++ b/nixos/tests/deluge.nix
@@ -54,8 +54,10 @@ import ./make-test-python.nix ({ pkgs, ...} : {
     declarative.wait_for_unit("deluged")
     declarative.wait_for_unit("delugeweb")
     declarative.wait_until_succeeds("curl --fail http://declarative:3142")
+
+    # deluge-console always exits with 1. https://dev.deluge-torrent.org/ticket/3291
     declarative.succeed(
-        "deluge-console 'connect 127.0.0.1:58846 andrew password; help' | grep -q 'rm.*Remove a torrent'"
+        "(deluge-console 'connect 127.0.0.1:58846 andrew password; help' || true) | grep -q 'rm.*Remove a torrent'"
     )
   '';
 })
