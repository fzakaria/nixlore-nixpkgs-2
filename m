From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests/miriway: Explicitly enable X11 for XWayland testing
Date: Sat, 18 Feb 2023 19:45:17 +0000
Message-ID: <216999.patch.0de3431e303e@nixpkgs.nixlore.dev>
In-Reply-To: <216999@nixpkgs.nixlore.dev>
References: <216999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216999/commits/0de3431e303e372e509f37479e856c23de6ecc18
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine without, but just in case
---
 nixos/tests/miriway.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/miriway.nix b/nixos/tests/miriway.nix
index 2ddac4cc61de..d0d9f16d40f9 100644
--- a/nixos/tests/miriway.nix
+++ b/nixos/tests/miriway.nix
@@ -33,6 +33,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       enable = true;
       config = ''
         add-wayland-extensions=all
+        enable-x11=
 
         ctrl-alt=t:foot --maximized
         ctrl-alt=a:env WINIT_UNIX_BACKEND=x11 WAYLAND_DISPLAY=invalid alacritty --option window.startup_mode=maximized
