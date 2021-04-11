From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Sun, 11 Apr 2021 20:53:22 +0000
Message-ID: <119172.rc611244641@nixpkgs.nixlore.dev>
In-Reply-To: <119172.patch.28e608f84b99@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.patch.28e608f84b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r611244641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/trafficserver.nix b/nixos/modules/services/web-servers/trafficserver.nix
> @@ -0,0 +1,317 @@
> [...]
> +        });
> +    };
> +
> +    records = mkOption {
> +      type = with types;
> +        let valueType = oneOf [ int float str (attrsOf valueType) ];
> +        in
> +        attrsOf valueType // {

```suggestion
        attrsOf [ int float str (attrsOf valueType) ] // {
```
