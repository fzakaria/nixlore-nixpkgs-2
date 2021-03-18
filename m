From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] nixos/github-runner: remove mkDefault for DynamicUser=
Date: Thu, 18 Mar 2021 20:01:27 +0000
Message-ID: <116775.patch.08df6faed202@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/08df6faed202abcbcfdb5d590c8d8f5afbf05525
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/github-runner.nix       | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index a68e9f087e72..9e65b916b742 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -241,8 +241,10 @@ in
         StateDirectoryMode = "0700";
         WorkingDirectory = runnerRoot;
 
-        # By default, use a dynamically allocated user
-        DynamicUser = mkDefault true;
+        # By default, use a dynamically allocated user with a name and group
+        # equal to the service unit name (which is the systemd default for
+        # DynamicUser=true; just set explicitly for the sake of clarity).
+        DynamicUser = true;
         User = name;
         Group = name;
 
