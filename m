From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 01:32:10 +0000
Message-ID: <258558.rc1372473123@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1372473123
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,138 @@
> [...]
> +      };
> +    in valueType;
> +    generate = name: value:
> +      let mkParam = k: v:
> +            if v == null then []
> +            else if isBool v then optional v ("--"+k)
> +            else [("--"+k) v];
> +      in escapeShellArgs (builtins.concatLists (mapAttrsToList mkParam value));

This exists :grin: 

```suggestion
    generate = lib.cli.toGNUCommandLineShell { };
```
