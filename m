From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Sat, 03 Oct 2020 22:51:46 +0000
Message-ID: <91121.c703174186@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-703174186
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @m1cr0man I forgot to update the dns records first so it failed to enable ssl for three subdomains (letsencrypt)
>...
> This doesn't make sense. Do you know whether there are multiple attempts and if how you can disable that?

Can you check how many times the acme-$domain.service was run, by looking at `journalctl -u acme-$domain.service`? It may be that the systemd service automatically retried. Since accounts are shared across certs you would easily rack up that 5 failures per hour. You will definitely see from the logs whether it was a systemd retry or some functionality within lego.
