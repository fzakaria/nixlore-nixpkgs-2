From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sing-box: set umask 0077 when generating configuration file
Date: Tue, 27 Jun 2023 08:15:19 +0000
Message-ID: <240072.patch.e52b401a955d@nixpkgs.nixlore.dev>
In-Reply-To: <240072@nixpkgs.nixlore.dev>
References: <240072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240072/commits/e52b401a955dc1a5b85cd9816c20d7c2025d1fad
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sing-box.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
index d32725f77147..a884bcd271ec 100644
--- a/nixos/modules/services/networking/sing-box.nix
+++ b/nixos/modules/services/networking/sing-box.nix
@@ -56,6 +56,7 @@ in
 
     systemd.services.sing-box = {
       preStart = ''
+        umask 0077
         mkdir -p /etc/sing-box
         ${utils.genJqSecretsReplacementSnippet cfg.settings "/etc/sing-box/config.json"}
       '';
