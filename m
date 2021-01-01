From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: update relabel_action list
Date: Fri, 01 Jan 2021 02:13:05 +0000
Message-ID: <107890.rc550719559@nixpkgs.nixlore.dev>
In-Reply-To: <107890.patch.287939e2eddc@nixpkgs.nixlore.dev>
References: <107890@nixpkgs.nixlore.dev> <107890.patch.287939e2eddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107890#discussion_r550719559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -554,10 +554,21 @@ let
> [...]
> +            "drop"
> +            "hashmod"
> +            "labelmap"
> +            "labeldrop"
> +            "labelkeep"
> +          ];
> +        in
> +        mkDefOpt (types.enum possibleActions) "replace" ''

```suggestion
        mkDefOpt (types.enum ["replace" "keep" "drop" "hashmod" "labelmap" "labeldrop" "labelkeep"]) "replace" ''
```
