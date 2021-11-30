From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/github-runner: use `!` for `ExecStartPre`
Date: Tue, 30 Nov 2021 19:02:39 +0000
Message-ID: <148047.patch.d200eea34f0b@nixpkgs.nixlore.dev>
In-Reply-To: <148047@nixpkgs.nixlore.dev>
References: <148047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148047/commits/d200eea34f0b4925ba312f268e9fa2e2d9a4f22e
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `!` instead of `+` to move and adapt the permissions of credentials
with `ExecStartPre=` scripts. The `!` prefix grants less privileges than
`+`. Also, `!` explicitly makes sure that the dynamic user/group pair
(`DynamicUser=`) is allocated before running the command. This is
necessary as we change the owner of files to the dynamically allocated
user.
---
 .../modules/services/continuous-integration/github-runner.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
index 943c1e4598df..4a53221c912b 100644
--- a/nixos/modules/services/continuous-integration/github-runner.nix
+++ b/nixos/modules/services/continuous-integration/github-runner.nix
@@ -249,10 +249,10 @@ in
             '';
           in
           map (x: "${x} ${escapeShellArgs [ stateDir runtimeDir logsDir ]}") [
-            "+${ownConfigTokens}" # runs as root
+            "!${ownConfigTokens}" # runs as root
             unconfigureRunner
             configureRunner
-            "+${disownConfigTokens}" # runs as root
+            "!${disownConfigTokens}" # runs as root
             setupRuntimeDir
           ];
 
