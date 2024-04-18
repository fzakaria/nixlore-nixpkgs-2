From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Thu, 18 Apr 2024 12:08:27 +0000
Message-ID: <247118.r2008691291@nixpkgs.nixlore.dev>
In-Reply-To: <247118@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#pullrequestreview-2008691291
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's excellent work, almost idiomatic.

There's only one slight problem, it's the usage of the `enableNginx` pattern.
AFAIK the good way to do this is to provide a `nginx` subconfiguration fragment which reuse the NGINX types (look in other modules how they do it) and once you do something like `services.netbird.dashboard.nginx.enable = true;` or if the subfragment is non-null, you make use of NGINX.

This way, we can easily separate webservers implementation from the rest.

I do not deem this a blocker for this enormous PR and this is future work for anyone who care about other webservers and this ecosystem.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
