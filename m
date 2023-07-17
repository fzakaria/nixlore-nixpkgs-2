From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add commonServerConfig option
Date: Mon, 17 Jul 2023 19:29:41 +0000
Message-ID: <240429.c1638745814@nixpkgs.nixlore.dev>
In-Reply-To: <240429@nixpkgs.nixlore.dev>
References: <240429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240429#issuecomment-1638745814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The NGINX module is too complicated to provide simple ad-hoc options IMHO, I'd accept an approach where you would have the capability to attach "common server config" to a group of servers rather than all servers.

If you know what you are doing then it isn't, for example I am doing:

```
commonServerConfig = ''
  more_set_headers "Server: Internal Server Error";
'';
```

> `commonServerConfig."*" = {...};` and for example, `virtualHosts.partOfGroup = "*"` or something.

How isn't that making the module even more complicated? Also that is not solving my problem where I want to attach some common config to every virtualHost without touching every virtualHost.
