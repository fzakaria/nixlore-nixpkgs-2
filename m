From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Sun, 03 Dec 2023 18:31:16 +0000
Message-ID: <238711.c1837561808@nixpkgs.nixlore.dev>
In-Reply-To: <238711@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#issuecomment-1837561808
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this fixes the test:
```diff
diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index d7963866d4e2..e53bfa7453bc 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -24,7 +24,7 @@ let tests = {
       alacritty.pkg = p: p.alacritty;
 
       contour.pkg = p: p.contour;
-      contour.cmd = "contour $command";
+      contour.cmd = "contour early-exit-threshold 0 execute $command";
 
       cool-retro-term.pkg = p: p.cool-retro-term;
       cool-retro-term.colourTest = false; # broken by gloss effect
```
