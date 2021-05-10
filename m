From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Mon, 10 May 2021 21:59:04 +0000
Message-ID: <104457.rc629710725@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc616147824@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc616147824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r629710725
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,569 @@
> [...]
> +        default = 80;
> +        example = "/run/public-inbox-httpd.sock";
> +        description = ''
> +          Listening port or systemd's ListenStream= entry
> +          to be used as a reverse proxy, eg. in nginx:
> +          `locations."/inbox".proxyPass = "http://unix:''${config.services.public-inbox.http.port}:/inbox";`
> +          Set to null and use `systemd.sockets.public-inbox-httpd.listenStreams`
> +          if you need a more advanced listening.

I'm not sure to understand what you want, isn't `openFirewall` working well enough?
