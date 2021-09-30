From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/tmux: specify wanted plugins
Date: Thu, 30 Sep 2021 12:31:28 +0000
Message-ID: <138439.rc719357097@nixpkgs.nixlore.dev>
In-Reply-To: <138439.patch.7be304a54393@nixpkgs.nixlore.dev>
References: <138439@nixpkgs.nixlore.dev> <138439.patch.7be304a54393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138439#discussion_r719357097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tmux.nix b/nixos/modules/programs/tmux.nix
> @@ -52,6 +52,12 @@ let
>      set  -s escape-time       ${toString cfg.escapeTime}
>      set  -g history-limit     ${toString cfg.historyLimit}
>  
> +    ${if (cfg.plugins != []) then ''
> +    # Run plugins
> +    ${lib.concatMapStringsSep "\n" (x: "run-shell ${x.rtp}") cfg.plugins}
> +
> +    '' else ""}

```suggestion
    ${lib.optionalString (cfg.plugins != []) ''
    # Run plugins
    ${lib.concatMapStringsSep "\n" (x: "run-shell ${x.rtp}") cfg.plugins}

    ''}
```
