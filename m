From: "Sophie Tauchert" <sophie.tauchert@relaxdays.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] nixos/synapse: add documentation for required reverse proxy setup
Date: Thu, 06 Jul 2023 21:32:10 +0000
Message-ID: <241973.patch.aed8a5c6cd84@nixpkgs.nixlore.dev>
In-Reply-To: <241973@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973/commits/aed8a5c6cd849a8fa819ccdbd6877915227d500a
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/synapse.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index e49c0d12a4f4..0ece1cb48ce0 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -850,6 +850,12 @@ in {
 
             A redis server is required for running workers. A local one can be enabled
             using [`services.matrix-synapse.configureRedisLocally`](#opt-services.matrix-synapse.configureRedisLocally).
+
+            Workers also require a proper reverse proxy setup to direct incoming requests to the appropriate process. See
+            the [reverse proxy documentation](https://matrix-org.github.io/synapse/latest/reverse_proxy.html) for a
+            general reverse proxying setup and
+            the [worker documentation](https://matrix-org.github.io/synapse/latest/workers.html#available-worker-applications)
+            for the available endpoints per worker application.
           :::
         '';
         type = types.attrsOf (types.submodule ({name, ...}: {
