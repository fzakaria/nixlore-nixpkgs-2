From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sun, 02 May 2021 09:13:56 +0000
Message-ID: <119132.rc624660755@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc619955711@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc619955711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r624660755
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -0,0 +1,358 @@
> [...]
> +                    '';
> +                    description = ''
> +                      The email for the Reply-To: header in emails
> +                    '';
> +                  };
> +                };
> +
> +                "Mobilizon.Storage.Repo" = {

It uses a line that is actually already included in most distributions of Postgresql:

```
# type database user address method
# "local" is for Unix domain socket connections only
local  all      all          trust 
```

This allows anyone who has a connection to postgresql using the unix socket in the socket_dir to be already trusted, provided that a postgres user with the same name as the unix user connecting to the socket exists. The security model is that, if someone has already access to the filesystem to that extent, it must already be a trusted process.
