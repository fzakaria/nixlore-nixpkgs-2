From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 12:20:57 +0000
Message-ID: <126531.rc659161552@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc651369829@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc651369829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659161552
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
> @@ -0,0 +1,235 @@
> [...]
> +        "~* ^/(api|dav|\.well-known)/" = {
> +          proxyPass = "http://localhost:3456";
> +          extraConfig = ''
> +            client_max_body_size 20M;
> +          '';
> +        };
> +      };
> +    };

At what point do you want an explanation or an option? For me it would also be ok to serve over SSL by default, but I don't think everyone wants that.

For example, the nextcloud nixos module doesn't have SSL enabled by default either. There you have to activate it yourself, for example with:
```
services.nginx.virtualHosts."${config.services.nextcloud.hostName}" = {
  enableACME = true;
  forceSSL = true;
};
```
Maybe that would also be an option here.
