From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: include and utilize systemd service from upstream
Date: Thu, 25 Nov 2021 03:07:40 +0000
Message-ID: <147305.rc756541161@nixpkgs.nixlore.dev>
In-Reply-To: <147305.patch.97e0158a719f@nixpkgs.nixlore.dev>
References: <147305@nixpkgs.nixlore.dev> <147305.patch.97e0158a719f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147305#discussion_r756541161
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -171,34 +171,24 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    systemd.packages = [ cfg.package ];

Sorry to ask a noob question, but I'm not very familiar with this systemd.packages option.
From what I understand it sets up systemd files from the given packages https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L955
It looks like in the code, there is a `type` parameter though that is needed. Does it work by just putting a file inside $package/lib/systemd ?

My other question pertains to what happens to the rest of the unit defined here ? Like the ExecStart and ExecReload are in conflict with the ones supplied by the upstream service unit right ? How do those get merged ?
