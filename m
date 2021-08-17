From: "Malte Tammena" <malte.tammena@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix `security.pam.yubico.challengeResponsePath` type
Date: Tue, 17 Aug 2021 16:06:38 +0000
Message-ID: <134475.patch.891e537592bc@nixpkgs.nixlore.dev>
In-Reply-To: <134475@nixpkgs.nixlore.dev>
References: <134475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134475/commits/891e537592bc6460dc06c44d734a4c4ea47a1ae3
X-GitHub-Login: MalteT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config is optional and may be left `null`.
---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 9a6c7d178257..5400ba1ef989 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -828,7 +828,7 @@ in
       };
       challengeResponsePath = mkOption {
         default = null;
-        type = types.path;
+        type = types.nullOr types.path;
         description = ''
           If not null, set the path used by yubico pam module where the challenge expected response is stored.
 
