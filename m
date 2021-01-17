From: "Alexei Colin" <ac@alexeicolin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: rust: fix syntax error in declarative overlay
Date: Sun, 17 Jan 2021 06:37:46 +0000
Message-ID: <109603.patch.72bebd8c0c4e@nixpkgs.nixlore.dev>
In-Reply-To: <109603@nixpkgs.nixlore.dev>
References: <109603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109603/commits/72bebd8c0c4e8fdab99f04e51782ad6687f4881f
X-GitHub-Login: alexeicolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise pasting the snippet into shell.nix results in:

	error: syntax error, unexpected '=', expecting $end, at /.../shell.nix:2:9

Signed-off-by: Alexei Colin <ac@alexeicolin.com>
---
 doc/languages-frameworks/rust.section.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 092e84461b81..dda8d485365e 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -567,12 +567,13 @@ in the `~/.config/nixpkgs/overlays` directory.
 Add the following to your `configuration.nix`, `home-configuration.nix`, `shell.nix`, or similar:
 
 ```
-  nixpkgs = {
+{ pkgs ? import <nixpkgs> {
     overlays = [
       (import (builtins.fetchTarball https://github.com/mozilla/nixpkgs-mozilla/archive/master.tar.gz))
       # Further overlays go here
     ];
   };
+};
 ```
 
 Note that this will fetch the latest overlay version when rebuilding your system.
