From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Fri, 21 Oct 2022 15:12:50 +0000
Message-ID: <191768.rc1001908430@nixpkgs.nixlore.dev>
In-Reply-To: <191768.patch.dfdff2b94669@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.patch.dfdff2b94669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1001908430
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grafana/provision/default.nix b/nixos/tests/grafana/provision/default.nix
> @@ -0,0 +1,289 @@
> [...]
> +    };
> +  };
> +
> +  nodes = builtins.listToAttrs (map (provisionType:
> +    nameValuePair provisionType (mkMerge [
> +    baseGrafanaConf
> +    (extraNodeConfs.${provisionType} or {})
> +  ])) [ "provisionOld" "provisionNix" "provisionYaml" ]);

How about

```nix
let nodes = mapAttrs
  (const (nodeConf: mkMerge [ nodeConf baseGrafanaConf ]))
  extraNodeConfs; in nodes
```
?
