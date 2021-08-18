From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: add config option for multiple configurations
Date: Wed, 18 Aug 2021 21:37:41 +0000
Message-ID: <134384.rc691622076@nixpkgs.nixlore.dev>
In-Reply-To: <134384.patch.1b344da0f4a3@nixpkgs.nixlore.dev>
References: <134384@nixpkgs.nixlore.dev> <134384.patch.1b344da0f4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134384#discussion_r691622076
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -68,6 +73,31 @@ in
>        '';
>      };
>  
> +    configs = mkOption {
> +      type = types.attrsOf types.str;

```suggestion
      type = types.attrsOf types.lines;
```

`types.str` does not allow merging configuration, I suppose this is intended?
