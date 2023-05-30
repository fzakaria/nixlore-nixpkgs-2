From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sftpgo: Include openapi, static and templates folders
Date: Tue, 30 May 2023 12:59:13 +0000
Message-ID: <234998.patch.7f4bf644848a@nixpkgs.nixlore.dev>
In-Reply-To: <234998@nixpkgs.nixlore.dev>
References: <234998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234998/commits/7f4bf644848a4c823174391c71e3840d6178989e
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those are needed for serving the web client

(cherry picked from commit 12c32b5583e03ac3834b5e9fc60c76ff66151b5b)
---
 pkgs/servers/sftpgo/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sftpgo/default.nix b/pkgs/servers/sftpgo/default.nix
index 74bb33d4d957..3e673deb2d94 100644
--- a/pkgs/servers/sftpgo/default.nix
+++ b/pkgs/servers/sftpgo/default.nix
@@ -38,6 +38,10 @@ buildGoModule rec {
       --bash <($out/bin/sftpgo gen completion bash) \
       --zsh <($out/bin/sftpgo gen completion zsh) \
       --fish <($out/bin/sftpgo gen completion fish)
+
+    shareDirectory="$out/share/sftpgo"
+    mkdir -p "$shareDirectory"
+    cp -r ./{openapi,static,templates} "$shareDirectory"
   '';
 
   meta = with lib; {
