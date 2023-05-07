From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Sun, 07 May 2023 15:48:30 +0000
Message-ID: <218020.c1537474476@nixpkgs.nixlore.dev>
In-Reply-To: <218020@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#issuecomment-1537474476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those static assets, no matter if pre-compressed or not, are already cached perfectly by your browser.

Not on first page load and serving compressed assets reduces bandwidth. Precompressing them saves CPU by only encoding them once.

I just loaded my gitea which I open almost every day and none of the assets where cached and a x8 compression ratio (eg for the index.css stylesheet from ~880 kb to 100kb) is nothing to laugh at.

> Also, I did not manage to find any benchmarks (comparing with/without `STATIC_URL_PREFIX`), backing up the claim that this is, in fact, measurably faster.
> I've seen things like that, where one would expect speed improvements, not make a difference at all, or even completely backfire.

Serving static files with nginx from disk is faster than first streaming them from the application but the difference should be negligible for small files.

> At the very least, the simple setup from [docs.gitea.io/en-us/administration/reverse-proxies/#nginx](https://docs.gitea.io/en-us/administration/reverse-proxies/#nginx) should be preferred.

The examples there are very basic and only contain the bare minimum required options to get things working. Our nginx default config already includes more lines.

> I am also not keen of the idea of adding nginx/caddy/whatever options to every nixos service in nixpkgs in general.

If more config is required than just proxying a port then there should be an option for the most common usecases for nginx.
