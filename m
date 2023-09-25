From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.tinywl: fix by adding Mesa drivers
Date: Mon, 25 Sep 2023 07:50:58 +0000
Message-ID: <257219.patch.7f0389740238@nixpkgs.nixlore.dev>
In-Reply-To: <257219@nixpkgs.nixlore.dev>
References: <257219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257219/commits/7f0389740238d77e48c8fc8b9e231a471c1f881d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required since upstream commit 49738406 ("render: don't fall back to
Pixman if we have a render node").
---
 nixos/tests/tinywl.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/tinywl.nix b/nixos/tests/tinywl.nix
index 411cdb1f6419..9199866b57af 100644
--- a/nixos/tests/tinywl.nix
+++ b/nixos/tests/tinywl.nix
@@ -16,6 +16,8 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
         systemPackages = with pkgs; [ tinywl foot wayland-utils ];
       };
 
+      hardware.opengl.enable = true;
+
       # Automatically start TinyWL when logging in on tty1:
       programs.bash.loginShellInit = ''
         if [ "$(tty)" = "/dev/tty1" ]; then
