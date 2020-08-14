From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pinnwand: init; steck: init at 0.5.0; nixos/tests/pinnwand: init
Date: Fri, 14 Aug 2020 20:08:57 +0000
Message-ID: <89444.rc470842913@nixpkgs.nixlore.dev>
In-Reply-To: <89444.rc451373067@nixpkgs.nixlore.dev>
References: <89444@nixpkgs.nixlore.dev> <89444.rc451373067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89444#discussion_r470842913
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pinnwand.nix b/nixos/modules/services/misc/pinnwand.nix
> @@ -0,0 +1,62 @@
> [...]
> +        footer = ''
> +          View source code <//github.com/supakeen/pinnwand>, the removal </removal> or expiry </expiry> stories, or read the about </about> page.
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {

I guess for now I'll leave this out. I don't want to assume everyone wants to run nginx.

Anyway,here's my nginx config for this.

```nix
{
  services.nginx.virtualHosts."paste.${config.networking.domain}" = {
    forceSSL = true;
    enableACME = true;

    locations."/" = {
      proxyPass = "http://127.0.0.1:8000";
    };
  };
}
```
