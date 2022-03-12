From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 12 Mar 2022 12:19:03 +0000
Message-ID: <162624.rc825293444@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.dbd49febb5c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825293444
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -0,0 +1,227 @@
> [...]
> +    text = ''
> +      STATIC_ROOT = '${staticDir}'
> +      ALLOWED_HOSTS = ['*']
> +      DATABASE = {
> +        'NAME': 'netbox',
> +        'USER': 'netbox',
> +        'HOST': '/run/postgresql',
> +      }

Same applies as with the redis setup. Using peer authentication over unix sockets is neat, but may need to be revisited later.
