From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] caddy: install man pages
Date: Sun, 30 Apr 2023 08:41:54 +0000
Message-ID: <229082.patch.b1d6a6854d2e@nixpkgs.nixlore.dev>
In-Reply-To: <229082@nixpkgs.nixlore.dev>
References: <229082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229082/commits/b1d6a6854d2e51a0b3667cca363c068e1bc545f6
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f701851358739d8703ba4dcc29b6ef339f24203)
---
 pkgs/servers/caddy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
index b4cd637d3d02..dfba1d0f4927 100644
--- a/pkgs/servers/caddy/default.nix
+++ b/pkgs/servers/caddy/default.nix
@@ -43,6 +43,9 @@ buildGoModule {
     substituteInPlace $out/lib/systemd/system/caddy.service --replace "/usr/bin/caddy" "$out/bin/caddy"
     substituteInPlace $out/lib/systemd/system/caddy-api.service --replace "/usr/bin/caddy" "$out/bin/caddy"
 
+    $out/bin/caddy manpage --directory manpages
+    installManPage manpages/*
+
     installShellCompletion --cmd metal \
       --bash <($out/bin/caddy completion bash) \
       --zsh <($out/bin/caddy completion zsh)
