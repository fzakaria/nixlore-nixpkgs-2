From: "Roni Choudhury" <2903332+waxlamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Explain why `--impure` flag is needed
Date: Sat, 27 Mar 2021 22:14:54 +0000
Message-ID: <117842.patch.3bc77896c788@nixpkgs.nixlore.dev>
In-Reply-To: <117842@nixpkgs.nixlore.dev>
References: <117842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117842/commits/3bc77896c788a4566aeac9eb0eab1fd67980981b
X-GitHub-Login: waxlamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jonathan Ringer <jonringer@users.noreply.github.com>
---
 pkgs/stdenv/generic/check-meta.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 0c234d87e220..024dc0c55d83 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -135,8 +135,9 @@ let
       to ~/.config/nixpkgs/config.nix.
 
       d) If you are using the unstable `nix` commands (e.g., `nix run`, `nix
-      build`, `nix shell`, etc.), in addition to one of the fixes above, you
-      may need to use the `--impure` flag as well.
+      build`, `nix shell`, etc.), then nix will evaluate in "restrict-eval" mode which
+      denies it the ability to read a user's local configuration. Add `--impure`
+      to enable reading from the user's nix config directory.
     '';
 
   remediate_insecure = attrs:
