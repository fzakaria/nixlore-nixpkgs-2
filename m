From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Undo change to argument escaping
Date: Wed, 14 Dec 2022 16:27:38 +0000
Message-ID: <206096.patch.154a80295894@nixpkgs.nixlore.dev>
In-Reply-To: <206096@nixpkgs.nixlore.dev>
References: <206096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206096/commits/154a802958947dbeeb91c514b6f262e3f3e34854
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… as caught by @roberth

I don't remember why I originally made the change
---
 nixos/modules/services/system/self-deploy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index b3242112ee55..ce546a326f34 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -150,7 +150,7 @@ in
           git init ${repositoryDirectory}
         fi
 
-        ${gitWithRepo} fetch ${cfg.repository} ${lib.escapeShellArg cfg.branch}
+        ${gitWithRepo} fetch ${lib.escapeShellArg cfg.repository} ${lib.escapeShellArg cfg.branch}
 
         ${gitWithRepo} checkout FETCH_HEAD
 
