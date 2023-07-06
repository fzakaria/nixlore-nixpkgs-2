From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Thu, 06 Jul 2023 21:47:50 +0000
Message-ID: <241973.rc1254952338@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1254952338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -719,66 +815,128 @@ in {
> [...]
> +      let
> +        targetConfig =
> +          if hasWorkers
> +          then {
> +            partOf = [ "matrix-synapse.target" ];
> +            unitConfig = {
> +              ReloadPropagatedFrom = "matrix-synapse.target";
> +            };

```suggestion
            unitConfig.ReloadPropagatedFrom = "matrix-synapse.target";
```
