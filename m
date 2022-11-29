From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Tue, 29 Nov 2022 18:00:51 +0000
Message-ID: <198314.c1331079441@nixpkgs.nixlore.dev>
In-Reply-To: <198314@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#issuecomment-1331079441
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I see it now, anyway, we should not be using `/tmp` on systemd-enabled and reading the NGINX container service, it seems like it follow systemd directory structure by creating `var/log/nginx`
> 
> Needed completely remove nginx directories from `/tmp`?

Yes.

> 
> > so I guess a technical debt cleanup would involve to do `run/nginx` too.
> 
> Needed create a directory `run/nginx` in `pkgs/build-support/docker/examples.nix`?

Yes.
