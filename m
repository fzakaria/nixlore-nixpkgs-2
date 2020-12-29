From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/prometheus: use types.port for metrics port type
Date: Tue, 29 Dec 2020 18:17:29 +0000
Message-ID: <107895.patch.de96ffeb1c26@nixpkgs.nixlore.dev>
In-Reply-To: <107895@nixpkgs.nixlore.dev>
References: <107895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107895/commits/de96ffeb1c264a15635d0bdf4c6120aaa6296c7d
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 367250e28133..d46cacec0a70 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -594,7 +594,7 @@ let
         Refresh interval to re-read the cloud instance list.
       '';
 
-      port = mkDefOpt types.int "80" ''
+      port = mkDefOpt types.port "80" ''
         The port to scrape metrics from. If using the public IP address, this
         must instead be specified in the relabeling rule.
       '';
