From: "Victor Nawothnig" <dminuoso+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Strip ANSI escape sequences from gitlab-runner output
Date: Thu, 01 Sep 2022 12:26:07 +0000
Message-ID: <189263.patch.df11bf8837c2@nixpkgs.nixlore.dev>
In-Reply-To: <189263@nixpkgs.nixlore.dev>
References: <189263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189263/commits/df11bf8837c235f211a37c090246b56e4607370f
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/continuous-integration/gitlab-runner.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
index 9f076e2d7a23..9f301a6a5865 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner.nix
@@ -36,7 +36,7 @@ let
 
       # current and desired state
       NEEDED_SERVICES=$(echo ${concatStringsSep " " (attrNames hashedServices)} | tr " " "\n")
-      REGISTERED_SERVICES=$(gitlab-runner list 2>&1 | grep 'Executor' | awk '{ print $1 }')
+      REGISTERED_SERVICES=$(gitlab-runner list 2>&1 | grep 'Executor' | perl -pe 's/\x1b\[[0-9;]*[mG]//g' | awk '{ print $1 }')
 
       # difference between current and desired state
       NEW_SERVICES=$(grep -vxF -f <(echo "$REGISTERED_SERVICES") <(echo "$NEEDED_SERVICES") || true)
@@ -93,7 +93,7 @@ let
       '') hashedServices)}
 
       # unregister old services
-      for NAME in $(echo "$OLD_SERVICES")
+      for NAME in "$OLD_SERVICES"
       do
         [ ! -z "$NAME" ] && gitlab-runner unregister \
           --name "$NAME" && sleep 1
