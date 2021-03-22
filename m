From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.redhat.java: fix eval
Date: Mon, 22 Mar 2021 21:49:51 +0000
Message-ID: <117289.patch.74068b42ade5@nixpkgs.nixlore.dev>
In-Reply-To: <117289@nixpkgs.nixlore.dev>
References: <117289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117289/commits/74068b42ade50ca068e3317b1bf97a411e88cb5f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin's jdk has no version attribute currently, holding back
nixos-unstable-small.
---
 pkgs/misc/vscode-extensions/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index a8a9f8bf1c42..98f3e4dbccfd 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -604,7 +604,9 @@ let
         buildInputs = [ jdk ];
         meta = {
           license = lib.licenses.epl20;
-          broken = lib.versionAtLeast "11" jdk.version;
+          # FIXME: jdk.version should also exist on darwin
+          broken = !(jdk ? version) ||
+            lib.versionAtLeast "11" jdk.version;
         };
       };
 
