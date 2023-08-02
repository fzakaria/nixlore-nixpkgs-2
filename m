From: "Anton Kindestam" <antonki@kth.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xterm: add --enable-exec-xterm to configureFlags
Date: Wed, 02 Aug 2023 11:05:55 +0000
Message-ID: <246764.patch.3161a481fa05@nixpkgs.nixlore.dev>
In-Reply-To: <246764@nixpkgs.nixlore.dev>
References: <246764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246764/commits/3161a481fa05bde09e1ec3e427dd99107f357f3b
X-GitHub-Login: xantoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building xterm with this option allows you to add a binding to spawn
new xterm windows in the current working directory by adding something
like the following to your ~/.Xresources or ~/.Xdefaults:

XTerm*VT100*translations:       #override \
        Ctrl Shift <Key>n: spawn-new-terminal()

This is quite the handy feature, so I think it should be included!
---
 pkgs/applications/terminal-emulators/xterm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/terminal-emulators/xterm/default.nix b/pkgs/applications/terminal-emulators/xterm/default.nix
index f037867aee43..8c334d0cc814 100644
--- a/pkgs/applications/terminal-emulators/xterm/default.nix
+++ b/pkgs/applications/terminal-emulators/xterm/default.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation rec {
     "--enable-doublechars"
     "--enable-luit"
     "--enable-mini-luit"
+    "--enable-exec-xterm"
     "--with-tty-group=tty"
     "--with-app-defaults=$(out)/lib/X11/app-defaults"
   ] ++ lib.optional enableDecLocator "--enable-dec-locator";
