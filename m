From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] promscale: 0.6.2 -> 0.7.1
Date: Wed, 08 Dec 2021 13:44:06 +0000
Message-ID: <149609.rc764877849@nixpkgs.nixlore.dev>
In-Reply-To: <149609.rc764845674@nixpkgs.nixlore.dev>
References: <149609@nixpkgs.nixlore.dev> <149609.rc764845674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149609#discussion_r764877849
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/promscale/default.nix b/pkgs/servers/monitoring/prometheus/promscale/default.nix
> @@ -29,6 +29,10 @@ buildGoModule rec {
>      fi
>    '';
>  
> +  patches = [
> +    ./0001-remove-jaeger-test-dep.patch
> +  ];
> +

```
--- a/pkgs/servers/monitoring/prometheus/promscale/default.nix
+++ b/pkgs/servers/monitoring/prometheus/promscale/default.nix
@@ -14,6 +14,10 @@ buildGoModule rec {
     sha256 = "sha256-OMDl8RGFOMW+KNX2tNHusJY/6gLZxuWCI3c0E/oqrfE=";
   };

+  patches = [
+    ./0001-remove-jaeger-test-dep.patch
+  ];
+
   vendorSha256 = "sha256-IwHngKiQ+TangEj5PcdiGoLxQJrt/Y3EtbSYZYmfUOE=";

   ldflags = [ "-s" "-w" "-X github.com/timescale/promscale/pkg/version.Version=${version}" "-X github.com/timescale/promscale/pkg/version.CommitHash=${src.rev}" ];
@@ -29,10 +33,6 @@ buildGoModule rec {
     fi
   '';

-  patches = [
-    ./0001-remove-jaeger-test-dep.patch
-  ];
-
   meta = with lib; {
     description = "An open-source analytical platform for Prometheus metrics";
     homepage = "https://github.com/timescale/promscale";
```
