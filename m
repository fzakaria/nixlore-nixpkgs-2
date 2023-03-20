From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Mon, 20 Mar 2023 08:49:36 +0000
Message-ID: <218020.rc1141791353@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1131773915@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1131773915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1141791353
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -617,7 +666,9 @@ in
>        };
>      };
>  
> -    users.groups.gitea = {};
> +    users.groups.gitea = {
> +      members = lib.optional cfg.configureNginx config.services.nginx.user;
> +    };

On one of my servers, I get
```
ls -la /run | grep gitea
drwxr-xr-x  2 gitea         gitea           80 Mar 20 09:38 gitea
```

Which is neither your value nor the value set in
https://github.com/NixOS/nixpkgs/blob/98df3b1874578b41650528a63827412e8c960875/nixos/modules/services/misc/gitea.nix#L572

Really odd :eyes: 
`RuntimeDirectoryMode=0755` should set the correct permisssions.

Seems to apply to other services too, despite their systemd unit setting `RuntimeDirectoryMode` as well.
I will try to investigate this further.
