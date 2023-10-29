From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sun, 29 Oct 2023 00:59:46 +0000
Message-ID: <122608.rc1375344687@nixpkgs.nixlore.dev>
In-Reply-To: <122608.patch.266283bec3ae@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.patch.266283bec3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1375344687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/make-layers.nix b/pkgs/build-support/docker/make-layers.nix
> @@ -0,0 +1,47 @@
> [...]
> +          jq '. + { "pipeline": $pipeline[0] }' \
> +            --slurpfile pipeline "$pipeline" \
> +            .attrs.json > flatten_references_graph_arg.json
> +
> +          flatten_references_graph_arg=flatten_references_graph_arg.json
> +        fi
> +
> +        ${if debug then "DEBUG=True" else ""} \

```suggestion
        ${lib.optionalString debug "DEBUG=True"} \
```
