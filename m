From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add missing option enable
Date: Fri, 01 Oct 2021 15:18:14 +0000
Message-ID: <140060.c932321795@nixpkgs.nixlore.dev>
In-Reply-To: <140060@nixpkgs.nixlore.dev>
References: <140060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140060#issuecomment-932321795
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking some more about it, the ideal situation I think for things that can be exposed would be to have an attribute for each proxy. a bit like https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/web-apps/jitsi-meet.nix#L132
so something like
```
options.nginx = {
   enable ...
   nginx_specific options...
}
options.caddy = {
  enable ...
  caddy specific
}
```
trying to have a common interface does not seem straightforward nor intuitive.
I think it's still valuable to have some default configurations that are usable, to give an idea of what is needed for the service. Whoever doesn't like the default config can take the things they like from the default and copy them. 

The one problem I didn't realise before is that what if people want to disable the reverse proxy and use their own settings. I didn't see reading the module a way to do that easily.
