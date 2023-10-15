From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Sun, 15 Oct 2023 08:39:21 +0000
Message-ID: <244941.rc1359833846@nixpkgs.nixlore.dev>
In-Reply-To: <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1359833846
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1028,45 +227,91 @@ in
> [...]
> +          "CMD_CONFIG_FILE=/run/${name}/config.json"
>            "NODE_ENV=production"
>          ];
> -        Restart = "always";
> -        User = name;
> +
> +        # Hardening
> +        CapabilityBoundingSet = "";

```suggestion
        CapabilityBoundingSet = "";
        AmbientCapabilities = "";
```
