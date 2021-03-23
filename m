From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.redhat.java: mark as broken, not available
Date: Tue, 23 Mar 2021 09:39:43 +0000
Message-ID: <117331.patch.cb8951aeb34a@nixpkgs.nixlore.dev>
In-Reply-To: <117331@nixpkgs.nixlore.dev>
References: <117331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117331/commits/cb8951aeb34ac3e10800f5b5c48f1d070ab4aef3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is available for jdk >= 11 and broken for jdk < 11.
---
 pkgs/misc/vscode-extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 095db2d31cc6..533c2e3f4a03 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -604,7 +604,7 @@ let
         buildInputs = [ jdk ];
         meta = {
           license = lib.licenses.epl20;
-          broken = lib.versionAtLeast jdk.version "11";
+          broken = lib.versionOlder jdk.version "11";
         };
       };
 
