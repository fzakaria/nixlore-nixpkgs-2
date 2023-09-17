From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: ensure vhosts come after user-specified `cfg.extraConfig`
Date: Sun, 17 Sep 2023 12:13:35 +0000
Message-ID: <255264.rc1328086550@nixpkgs.nixlore.dev>
In-Reply-To: <255264.rc1328052753@nixpkgs.nixlore.dev>
References: <255264@nixpkgs.nixlore.dev> <255264.rc1328052753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255264#discussion_r1328086550
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -340,7 +340,7 @@ in
>        groups = config.users.groups;
>      }) acmeHosts;
>  
> -    services.caddy.extraConfig = concatMapStringsSep "\n" mkVHostConf virtualHosts;
> +    services.caddy.extraConfig = lib.mkAfter (concatMapStringsSep "\n" mkVHostConf virtualHosts);

They could always use `lib.mkOrder` as an alternative, I guess, but I like your idea much more.
Thanks!
