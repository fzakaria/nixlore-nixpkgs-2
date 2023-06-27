From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tmate-ssh-server: fix test by opening port on firewall
Date: Tue, 27 Jun 2023 13:22:25 +0000
Message-ID: <240121.patch.6ecfdd3fa469@nixpkgs.nixlore.dev>
In-Reply-To: <240121@nixpkgs.nixlore.dev>
References: <240121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240121/commits/6ecfdd3fa4692c863e28a48f2be4a256db5bd9b5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/tmate-ssh-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/tmate-ssh-server.nix b/nixos/tests/tmate-ssh-server.nix
index e7f94db9bfcf..122434c505c1 100644
--- a/nixos/tests/tmate-ssh-server.nix
+++ b/nixos/tests/tmate-ssh-server.nix
@@ -24,6 +24,7 @@ in
         services.tmate-ssh-server = {
           enable = true;
           port = 2223;
+          openFirewall = true;
         };
       };
       client = { ... }: {
