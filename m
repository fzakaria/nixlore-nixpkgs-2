From: "Doug Campos" <qmx@qmx.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix build error on nix-darwin
Date: Thu, 07 Jan 2021 03:47:20 +0000
Message-ID: <108637.patch.a15e24a4952e@nixpkgs.nixlore.dev>
In-Reply-To: <108637@nixpkgs.nixlore.dev>
References: <108637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108637/commits/a15e24a4952ea6e5aa7b71d20c42722d9993cafd
X-GitHub-Login: qmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this derivation fails on nix-darwin with a missing 'installManPage'
---
 .../version-management/git-and-tools/gh/default.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/gh/default.nix b/pkgs/applications/version-management/git-and-tools/gh/default.nix
index 7ba8a652d806..74b34c640225 100644
--- a/pkgs/applications/version-management/git-and-tools/gh/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/gh/default.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = "1ih7z883pffb6hnx51h8823d95b52d6dy1gk6ln7j25fqhcfvsy8";
 
+  buildInputs = [ installShellFiles ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   buildPhase = ''
