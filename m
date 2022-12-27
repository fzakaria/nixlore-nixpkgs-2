From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/macos-builder: Simplify error message
Date: Tue, 27 Dec 2022 11:27:20 +0000
Message-ID: <207958.patch.62c8b5bf85b0@nixpkgs.nixlore.dev>
In-Reply-To: <207958@nixpkgs.nixlore.dev>
References: <207958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207958/commits/62c8b5bf85b064478e9696c365ead13a8981898a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `system` argument is usually implied, and not hard to figure out.

Co-authored-by: Gabriella Gonzalez <Gabriel439@gmail.com>
---
 nixos/modules/profiles/macos-builder.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
index edb53cc0da10..ee76112a094c 100644
--- a/nixos/modules/profiles/macos-builder.nix
+++ b/nixos/modules/profiles/macos-builder.nix
@@ -114,11 +114,7 @@ in
       Please inspect the trace of the following command to figure out which module
       has a dependency on stateVersion.
 
-        nix-instantiate --argstr system x86_64-darwin -A darwin.builder --show-trace
-
-      or
-
-        nix-instantiate --argstr system aarch64-darwin -A darwin.builder --show-trace
+        nix-instantiate --attr darwin.builder --show-trace
 
       If this error occurred while evaluating the static part of the option
       documentation, the problem may be fixed by adding defaultText to an option.
