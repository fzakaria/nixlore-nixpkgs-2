From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs.pkgs.ada-mode: enforce $NIX_BUILD_CORES
Date: Fri, 06 Aug 2021 20:31:40 +0000
Message-ID: <132931.patch.f3670095dbbd@nixpkgs.nixlore.dev>
In-Reply-To: <132931@nixpkgs.nixlore.dev>
References: <132931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132931/commits/f3670095dbbd51fef6aabc6322e715ce7dab4006
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prevent gprbuild to detect the amount of available cores and enforce user settings.
---
 .../applications/editors/emacs/elisp-packages/elpa-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
index 821960d1338e..59ad28052fae 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
@@ -87,7 +87,7 @@ self: let
         ];
 
         preInstall = ''
-          ./build.sh
+          ./build.sh -j$NIX_BUILD_CORES
         '';
 
         postInstall = ''
