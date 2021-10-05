From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-telegram: add `prometheus-client` for metrics
Date: Tue, 05 Oct 2021 10:08:31 +0000
Message-ID: <140592.patch.9f9e32238b20@nixpkgs.nixlore.dev>
In-Reply-To: <140592@nixpkgs.nixlore.dev>
References: <140592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140592/commits/9f9e32238b200716a622bd743e6859495aa83db1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change I can do

    metrics:
        enabled: true
        listen_port: 8080

and retrieve metrics from `localhost:8080` for the telegram bridge.
---
 pkgs/servers/mautrix-telegram/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index fd26dfd3fc5f..87c13e972f5d 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -54,6 +54,7 @@ in python.pkgs.buildPythonPackage rec {
     pillow
     lxml
     setuptools
+    prometheus-client
   ] ++ lib.optionals withE2BE [
     asyncpg
     python-olm
