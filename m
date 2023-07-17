From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add commonServerConfig option
Date: Mon, 17 Jul 2023 21:48:45 +0000
Message-ID: <240429.c1638932804@nixpkgs.nixlore.dev>
In-Reply-To: <240429@nixpkgs.nixlore.dev>
References: <240429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240429#issuecomment-1638932804
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The NGINX module is too complicated to provide simple ad-hoc options IMHO, I'd accept an approach where you would have the capability to attach "common server config" to a group of servers rather than all servers.
> 
> If you know what you are doing then it isn't, for example I am doing:
> 
> ```
> commonServerConfig = ''
>   more_set_headers "Server: Internal Server Error";
> '';
> ```

Yeah, but **if you know what you are doing**: we should rather consider discussing how to make the NGINX module extensible for power users rather than having all power users keeping go at it.

Otherwise, it will just become increasingly inscrutable without proper planification and discussion on how to make it grow, you were not interested into the maintenance of NGINX, so I don't think it's responsible you just add stuff without caring about the long run.

> 
> > `commonServerConfig."*" = {...};` and for example, `virtualHosts.partOfGroup = "*"` or something.
> 
> How isn't that making the module even more complicated? Also that is not solving my problem where I want to attach some common config to every virtualHost without touching every virtualHost.

This is generic in the subsets of virtualHosts you want to reach, you can have a special string to have the subset := all virtual hosts.
