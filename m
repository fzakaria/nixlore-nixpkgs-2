From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cloudflared/default.nix
Date: Tue, 05 Apr 2022 21:18:05 +0000
Message-ID: <167419.patch.3c981e0ad329@nixpkgs.nixlore.dev>
In-Reply-To: <167419@nixpkgs.nixlore.dev>
References: <167419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167419/commits/3c981e0ad329be251c19018ec68a17fee58edfea
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cloudflared/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index 97e601b70ea5..566178d8305e 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -16,10 +16,8 @@ buildGoModule rec {
   ldflags = [ "-X main.Version=${version}" ];
 
   preCheck = ''
-    # Workaround for: sshgen_test.go:74:
-    #   mkdir /homeless-shelter/.cloudflared: no such file or directory
-
-    export HOME="''$(mktemp -d)";
+    # Workaround for: sshgen_test.go:74: mkdir /homeless-shelter/.cloudflared: no such file or directory
+    export HOME="$(mktemp -d)";
 
     # Workaround for: protocol_test.go:11:
     #   lookup protocol-v2.argotunnel.com on [::1]:53: read udp [::1]:51876->[::1]:53: read: connection refused
