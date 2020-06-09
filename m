From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/shellFiles: allow pkgs to be used in shellFiles
Date: Tue, 09 Jun 2020 16:17:28 +0000
Message-ID: <89943.patch.9b1bc039cf32@nixpkgs.nixlore.dev>
In-Reply-To: <89943@nixpkgs.nixlore.dev>
References: <89943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89943/commits/9b1bc039cf328214dcb7dcfc9e7434cb0b334b3e
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shell-files.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/config/shell-files.nix b/nixos/modules/config/shell-files.nix
index 7821bf8f292e..699684b0c369 100644
--- a/nixos/modules/config/shell-files.nix
+++ b/nixos/modules/config/shell-files.nix
@@ -24,6 +24,9 @@ let
     imports = concatMap
       (f: map f phases)
       (map shPkgsFn shells);
+    #Allows packages from nixpkgs to be used as shellFiles
+    config._module.check = false;
+
   };
 
   cfg = config.environment.shellFiles;
