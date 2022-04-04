From: "Gabriella Gonzalez" <gabriel@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix escaping
Date: Mon, 04 Apr 2022 21:35:12 +0000
Message-ID: <167240.patch.0a7de7484e93@nixpkgs.nixlore.dev>
In-Reply-To: <167240@nixpkgs.nixlore.dev>
References: <167240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167240/commits/0a7de7484e930ad61bfe42b78592259d09625ea8
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/self-deploy.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
index 2fe47026013c..2c59ea3ef8fd 100644
--- a/nixos/modules/services/system/self-deploy.nix
+++ b/nixos/modules/services/system/self-deploy.nix
@@ -143,12 +143,13 @@ in
       ] ++ lib.optionals (cfg.switchCommand == "boot") [ systemd ];
 
       script = ''
+        set -x
         if [ ! -e ${repositoryDirectory} ]; then
           mkdir --parents ${repositoryDirectory}
           git init ${repositoryDirectory}
         fi
 
-        ${gitWithRepo} fetch ${lib.escapeShellArg cfg.repository} ${lib.escapeShellArg cfg.branch}
+        ${gitWithRepo} fetch ${cfg.repository} ${lib.escapeShellArg cfg.branch}
 
         ${gitWithRepo} checkout FETCH_HEAD
 
