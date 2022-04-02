From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] prometheus: fix build
Date: Sat, 02 Apr 2022 22:41:22 +0000
Message-ID: <166968.c1086736602@nixpkgs.nixlore.dev>
In-Reply-To: <166968@nixpkgs.nixlore.dev>
References: <166968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166968#issuecomment-1086736602
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index 25053e83794..4ab3c8854dc 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -95,7 +95,7 @@ buildGoModule rec {
 
   vendorSha256 = "0qyv8vybx5wg8k8hwvrpp4hz9wv6g4kf9sq5v5qc2bxx6apc0s9r";
 
-  excludedPackages = [ "documentation/prometheus-mixin" ];
+  subPackages = [ "cmd/prometheus" "cmd/promtool" ];
 
   nativeBuildInputs = [ nodejs-14_x ];
 
```
