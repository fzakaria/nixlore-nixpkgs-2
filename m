From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: include and utilize systemd service from upstream
Date: Thu, 25 Nov 2021 04:15:19 +0000
Message-ID: <147305.rc756559913@nixpkgs.nixlore.dev>
In-Reply-To: <147305.rc756541161@nixpkgs.nixlore.dev>
References: <147305@nixpkgs.nixlore.dev> <147305.rc756541161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147305#discussion_r756559913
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

Thank you very much! I have not migrated to `caddy` yet (but am keen to do so on one of my servers soon) so testing is required and appreciated.

This isn't a NixOS feature really... moreso a `systemd` feature. While it is a standard feature and is used often enough in NixOS clearly by you asking this it justifies adding a comment. Something quick and simple should suffice:

```
# https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=
# If the empty string is assigned to this option, the list of commands to start is reset, prior assignments of this option will have no effect.
```

Sound good?
