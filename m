From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.triton: add completion
Date: Thu, 20 Jan 2022 18:14:40 +0000
Message-ID: <155920.patch.c0134288e7a2@nixpkgs.nixlore.dev>
In-Reply-To: <155920@nixpkgs.nixlore.dev>
References: <155920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155920/commits/c0134288e7a25e95d0ee926aa710118d39cf639a
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 7944e47a140e..97bf2ca79194 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -459,6 +459,13 @@ let
       meta = super.thelounge.meta // { maintainers = with lib.maintainers; [ winter ]; };
     };
 
+    triton = super.triton.override {
+      nativeBuildInputs = [ pkgs.installShellFiles ];
+      postInstall = ''
+        installShellCompletion --cmd triton --bash <($out/bin/triton completion)
+      '';
+    };
+
     yaml-language-server = super.yaml-language-server.override {
       nativeBuildInputs = [ pkgs.makeWrapper ];
       postInstall = ''
