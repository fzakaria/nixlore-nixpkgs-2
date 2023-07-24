From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/image: systemd-repart based GPT image builder
Date: Mon, 24 Jul 2023 22:31:34 +0000
Message-ID: <245250.rc1272823107@nixpkgs.nixlore.dev>
In-Reply-To: <245250@nixpkgs.nixlore.dev>
References: <245250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245250#discussion_r1272823107
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/gpt.nix b/nixos/modules/image/gpt.nix
> @@ -0,0 +1,199 @@
> [...]
> +        fileSystemTools = builtins.concatMap (f: fileSystemToolMapping."${f}") fileSystems;
> +
> +
> +        makeClosure = paths: pkgs.closureInfo { rootPaths = paths; };
> +
> +        addClosure = _name: partitionConfig: partitionConfig // (
> +          lib.optionalAttrs
> +            (partitionConfig ? "storePaths" && partitionConfig.storePaths != [ ])

```suggestion
            (partitionConfig.storePaths or []) != [ ]
```
