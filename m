From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mediawiki: make apache2 optional
Date: Wed, 26 Apr 2023 19:10:10 +0000
Message-ID: <227990.rc1178287226@nixpkgs.nixlore.dev>
In-Reply-To: <227990.patch.077e950f7a6b@nixpkgs.nixlore.dev>
References: <227990@nixpkgs.nixlore.dev> <227990.patch.077e950f7a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227990#discussion_r1178287226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -212,6 +220,13 @@ in
>          example = "/run/keys/mediawiki-password";
>        };
>  
> +      passwordSender = mkOption {
> +        type = types.str;
> +        default = if cfg.webserver == "httpd" then if cfg.httpd.virtualHost.adminAddr != null then cfg.httpd.virtualHost.adminAddr else config.services.httpd.adminAddr else "root@localhost";
> +        defaultText = literalExpression ''if cfg.webserver == "httpd" then if cfg.httpd.virtualHost.adminAddr != null then cfg.httpd.virtualHost.adminAddr else config.services.httpd.adminAddr else "root@localhost"'';

```suggestion
        default = 
          if cfg.webserver == "httpd" then
             if cfg.httpd.virtualHost.adminAddr != null
               then cfg.httpd.virtualHost.adminAddr
             else config.services.httpd.adminAddr
           else "root@localhost";
        defaultText = literalExpression ''
          if cfg.webserver == "httpd" then
            if cfg.httpd.virtualHost.adminAddr != null
              then cfg.httpd.virtualHost.adminAddr
              else config.services.httpd.adminAddr
            else "root@localhost"'';
```

More grokkable when unpacked.
