From: "Kototama" <kototama@posteo.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpra: add missing invoke python3 module
Date: Mon, 02 Jan 2023 12:42:01 +0000
Message-ID: <208748.patch.530f4c22d9bc@nixpkgs.nixlore.dev>
In-Reply-To: <208748@nixpkgs.nixlore.dev>
References: <208748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208748/commits/530f4c22d9bc031ea28cb2b90d0010d8f7106df4
X-GitHub-Login: kototama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents the following error when starting xpra:
xpra initialization error:
 connection failed: No module named 'invoke'
---
 pkgs/tools/X11/xpra/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index dd94f5ad46a2..05a36726c0c7 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -151,6 +151,7 @@ in buildPythonApplication rec {
     python-uinput
     pyxdg
     rencode
+    invoke
   ] ++ lib.optionals withNvenc [
     pycuda
     pynvml
