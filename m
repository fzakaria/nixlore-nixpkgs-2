From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add missing option enable
Date: Mon, 25 Oct 2021 09:36:54 +0000
Message-ID: <140060.c950725260@nixpkgs.nixlore.dev>
In-Reply-To: <140060@nixpkgs.nixlore.dev>
References: <140060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140060#issuecomment-950725260
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel the ideal solution is to have an `nginx` attribute and a `caddy` attribute. However I don't have the bandwidth to do that PR at the moment.
The simplest solution to me seems to just add to the release notes. Perhaps something like
```
DokuWiki
- the nginx option has been removed, in the new configuration, please use the `dokuwiki.webserver = "nginx"` instead.
- The "${hostname}" option has been deprecated, please use `dokuwiki.sites = [ "${hostname}" ]` instead
```

@onny could you please just add something along the lines of those 2 lines in the release notes (feel free to customize however you want). I feel it will do for now.
