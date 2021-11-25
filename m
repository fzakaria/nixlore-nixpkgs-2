From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: include and utilize systemd service from upstream
Date: Thu, 25 Nov 2021 03:30:10 +0000
Message-ID: <147305.rc756547486@nixpkgs.nixlore.dev>
In-Reply-To: <147305.rc756541161@nixpkgs.nixlore.dev>
References: <147305@nixpkgs.nixlore.dev> <147305.rc756541161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147305#discussion_r756547486
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -171,34 +171,24 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    systemd.packages = [ cfg.package ];

Good question. I haven't ever really gone through the implementation in detail. `caddy-api.service` won't be activated, though, because we don't add a `wantedBy` declaration to it in the module. See https://github.com/NixOS/nixpkgs/issues/81138 for details.

With `systemd` you can reset prior values of `ExecStart` by providing an empty value in your override, hence the `[ "<empty>" "<actual command>" ]` - so what I have in `ExecStart` and `ExecReload` completely tramples the upstream values.
