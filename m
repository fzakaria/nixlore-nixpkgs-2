From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/synapse: doc: suggest LoadCredential before nixops/sops
Date: Tue, 10 Oct 2023 12:54:52 +0000
Message-ID: <260212.patch.95831539521c@nixpkgs.nixlore.dev>
In-Reply-To: <260212@nixpkgs.nixlore.dev>
References: <260212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260212/commits/95831539521cf8073a2817ca251cb9841958afbe
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixops and similar are great, but require an upfront cost that is no
longer necessary now systemd can read root-only files for restricted
services through `LoadCredential`
Suggest the native method first in the service readme for simplicity
---
 nixos/modules/services/matrix/synapse.md | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/matrix/synapse.md b/nixos/modules/services/matrix/synapse.md
index 58be24204fcf..c5bb4f4ff245 100644
--- a/nixos/modules/services/matrix/synapse.md
+++ b/nixos/modules/services/matrix/synapse.md
@@ -150,17 +150,23 @@ in an additional file like this:
     ```
     registration_shared_secret: your-very-secret-secret
     ```
-  - Deploy the file with a secret-manager such as
+  - Get systemd LoadCredential to read the file somewhere the service can access
+    ```
+    {
+      systemd.services.matrix-synapse.serviceConfig.LoadCredential =
+        "matrix-shared-secret:/etc/nixos/secrets/matrix-shared-secret";
+    }
+    ```
+    Alternatively, you can deploy the file with a secret-manager such as
     [{option}`deployment.keys`](https://nixops.readthedocs.io/en/latest/overview.html#managing-keys)
-    from {manpage}`nixops(1)` or [sops-nix](https://github.com/Mic92/sops-nix/) to
-    e.g. {file}`/run/secrets/matrix-shared-secret` and ensure that it's readable
-    by `matrix-synapse`.
+    from {manpage}`nixops(1)` or [sops-nix](https://github.com/Mic92/sops-nix/)
+    and ensure that it's readable by `matrix-synapse` manually.
   - Include the file like this in your configuration:
 
     ```
     {
       services.matrix-synapse.extraConfigFiles = [
-        "/run/secrets/matrix-shared-secret"
+        "/run/credentials/matrix-synapse.service/matrix-shared-secret"
       ];
     }
     ```
