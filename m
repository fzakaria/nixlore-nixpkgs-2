From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-bash-completions: Reduce priority for Nix 2.4
Date: Fri, 26 Nov 2021 13:37:31 +0000
Message-ID: <147501.patch.af945e4f0a92@nixpkgs.nixlore.dev>
In-Reply-To: <147501@nixpkgs.nixlore.dev>
References: <147501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147501/commits/af945e4f0a923c8fe91b35422878d5b9f8e3fb62
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reducing the priority makes the system build prefer the Nix-provided
completions, for e.g. the new `nix` commands.

(cherry picked from commit 8608d393e87a33d8ebc95f76f4c5fa03467d096e)
---
 pkgs/shells/bash/nix-bash-completions/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/shells/bash/nix-bash-completions/default.nix b/pkgs/shells/bash/nix-bash-completions/default.nix
index 2034eed1f5da..2e8b49385fb4 100644
--- a/pkgs/shells/bash/nix-bash-completions/default.nix
+++ b/pkgs/shells/bash/nix-bash-completions/default.nix
@@ -32,5 +32,7 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     platforms = platforms.all;
     maintainers = with maintainers; [ hedning ];
+    # Set a lower priority such that the newly provided completion from Nix 2.4 are preferred.
+    priority = 10;
   };
 }
