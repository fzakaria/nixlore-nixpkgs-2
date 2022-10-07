From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] FHSEnv: export /etc/shells
Date: Fri, 07 Oct 2022 10:26:45 +0000
Message-ID: <194911.patch.95ff2c5b623d@nixpkgs.nixlore.dev>
In-Reply-To: <194911@nixpkgs.nixlore.dev>
References: <194911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194911/commits/95ff2c5b623d22f2b7a73395a68629ba4f1f0670
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/etc/shells is often read by programs to determine which shells should be
provided. Fixes problems with extensions in vscode-fhs
---
 pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
index f66ad38f7b86..7c1c00eae771 100644
--- a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
@@ -34,6 +34,7 @@ let
       "static"
       "nix" # mainly for nixUnstable users, but also for access to nix/netrc
       # Shells
+      "shells"
       "bashrc"
       "zshenv"
       "zshrc"
