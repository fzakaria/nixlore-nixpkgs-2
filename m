From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: include and utilize systemd service from upstream
Date: Thu, 25 Nov 2021 04:08:18 +0000
Message-ID: <147305.rc756558098@nixpkgs.nixlore.dev>
In-Reply-To: <147305.rc756541161@nixpkgs.nixlore.dev>
References: <147305@nixpkgs.nixlore.dev> <147305.rc756541161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147305#discussion_r756558098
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

Ok, let me test that tomorrow then. (just to make sure it works fine).

Should we add a comment about overriding a value by adding an empty string ? (If you feel this is standard enough, then feel free not to, just thought it might be easier for other people to understand in case it's one of the more exotic part of nixos).
