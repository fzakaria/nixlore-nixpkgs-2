From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Tue, 29 Nov 2022 16:48:39 +0000
Message-ID: <198314.c1330949840@nixpkgs.nixlore.dev>
In-Reply-To: <198314@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#issuecomment-1330949840
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why are we using explicit /tmp rather than using systemd features?
> 
> By default `PrivateTmp` option in systemd is used, which creates an isolated /tmp folder. Container does not use systemd, so have to create directory `tmp` manually.

Hmm, NixOS containers do not have a systemd PID1 or something? How can the service even start? It depends so much on systemd.

I do think that `/tmp` is not the question but why are we not using `RuntimeDirectory` and putting the cache into `/run/nginx/`?
