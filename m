From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sun, 12 Sep 2021 17:59:49 +0000
Message-ID: <119719.rc706872142@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc619719617@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc619719617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r706872142
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,276 @@
> [...]
> +    };
> +  };
> +
> +  ###### Implementation
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.etc."seafile/ccnet.conf".source = ccnetConf;

I prefer to use the `environment.etc` mechanism and avoid messing with copy/chown on init.
My understanding is that most services now accept a `dbSecretFile` to prevent storing credentials in nix store, I'm not sure how this relates to the use of `environment.etc`?

The strategy I went with for loading secrets is to fetch them from environment variables.

In `seahubExtraConf` for instance I have:
```python
import os
OAUTH_CLIENT_ID = os.getenv("OAUTH_CLIENT_ID")
OAUTH_CLIENT_SECRET = os.getenv("OAUTH_CLIENT_SECRET")
```
And use `systemd.services.seahub.serviceConfig.EnvironmentFile` to inject said env vars.
We could use the same pattern for DB credentials.
