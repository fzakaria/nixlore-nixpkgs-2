From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: add buildinfo
Date: Wed, 03 Mar 2021 00:38:49 +0000
Message-ID: <114911.rc586017028@nixpkgs.nixlore.dev>
In-Reply-To: <114911.patch.89aba1d889f7@nixpkgs.nixlore.dev>
References: <114911@nixpkgs.nixlore.dev> <114911.patch.89aba1d889f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114911#discussion_r586017028
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
> @@ -26,6 +26,10 @@ buildGoModule rec {
>  
>    passthru.tests = { inherit (nixosTests) loki; };
>  
> +  buildFlagsArray = let t = "github.com/grafana/loki/pkg/build"; in ''
> +    -ldflags=-X ${t}.Version=${version} -X ${t}.BuildUser=nix@nixpkgs -X ${t}.BuildDate=unknown -X ${t}.Branch=unknown -X ${t}.Revision=unknown

```suggestion
    -ldflags=-s -w -X ${t}.Version=${version} -X ${t}.BuildUser=nix@nixpkgs -X ${t}.BuildDate=unknown -X ${t}.Branch=unknown -X ${t}.Revision=unknown
```
