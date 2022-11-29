From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Tue, 29 Nov 2022 17:24:22 +0000
Message-ID: <198314.c1331014468@nixpkgs.nixlore.dev>
In-Reply-To: <198314@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#issuecomment-1331014468
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hmm, NixOS containers do not have a systemd PID1 or something? How can the service even start? It depends so much on systemd.
> > I do think that `/tmp` is not the question but why are we not using `RuntimeDirectory` and putting the cache into `/run/nginx/`?
> 
> Systemd service is not used to run nginx. Moving to `/run/nginx/` folder will not fix error.

I see it now, anyway, we should not be using `/tmp` on systemd-enabled and reading the NGINX container service, it seems like it follow systemd directory structure by creating `var/log/nginx`, so I guess a technical debt cleanup would involve to do `run/nginx` too.

At some point, we should be able to derive these folders to create given the systemd unit for example too, removing the need for doing it manually and thinking of possible paths.
