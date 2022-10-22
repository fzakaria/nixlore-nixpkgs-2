From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sat, 22 Oct 2022 11:11:07 +0000
Message-ID: <191768.rc1002443542@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc1001908430@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc1001908430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r1002443542
X-GitHub-Login: KFearsoff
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

Why do we need `const` here?
