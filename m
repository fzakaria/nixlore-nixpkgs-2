From: "Jamie McClymont" <jamie@kwiius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/terminal-emulators: fix test for st
Date: Fri, 13 Nov 2020 19:09:31 +0000
Message-ID: <103733.patch.c9e1475085ec@nixpkgs.nixlore.dev>
In-Reply-To: <103733@nixpkgs.nixlore.dev>
References: <103733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103733/commits/c9e1475085ec722c4398f23482c4fed1e34cac62
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some change in the last 24 hours altered the behaviour of st such that
it now dies with a non-zero exit code when the shell exits, so kill is
now necessary
---
 nixos/tests/terminal-emulators.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index a762b7b68db5..60161b80b965 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -77,6 +77,7 @@ let tests = {
       sakura.pkg = p: p.sakura;
 
       st.pkg = p: p.st;
+      st.kill = true;
 
       stupidterm.pkg = p: p.stupidterm;
       stupidterm.cmd = "stupidterm -- $command";
