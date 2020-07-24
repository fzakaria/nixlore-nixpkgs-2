From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] Add "Sensible Defaults"(?)
Date: Fri, 24 Jul 2020 16:25:51 +0000
Message-ID: <93777.patch.c7867c765def@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777/commits/c7867c765def5337dc1725aa75b6ac9805ada211
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/matrix-corporal.nix | 25 ++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
index e4bb3b74d68a..cffd80f3513d 100644
--- a/nixos/modules/services/misc/matrix-corporal.nix
+++ b/nixos/modules/services/misc/matrix-corporal.nix
@@ -17,7 +17,30 @@ in
 
     settings = lib.mkOption {
       type = lib.types.attrs;
-      default = {};
+      default = {
+        Matrix = {
+          HomeserverApiEndpoint = "localhost:8008";
+          TimeoutMilliseconds = 45000;
+        };
+        Reconciliation = {
+          UserId = "@matrix-corporal:" + cfg.settings.matrix.HomeserverDomainName;
+          RetryIntervalMilliseconds = 30000;
+        };
+        HttpGateway = {
+          ListenAddress = "127.0.0.1:41080";
+        };
+        HttpApi = {
+          Enabled = true;
+          ListenAddress = "127.0.0.1:41081";
+        };
+        PolicyProvider = {
+          Type = "static_file";
+          Path = "/etc/matrix-corporal/policy.json";
+        };
+        Misc = {
+          Debug = true;
+        };
+      };
       description = ''
         Configuration for matrix-corporal, see <link xlink:href="https://github.com/devture/matrix-corporal/blob/master/docs/configuration.md"/>
         for supported values.
