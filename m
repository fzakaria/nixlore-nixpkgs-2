From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: order after nss-lookup.target
Date: Tue, 20 Oct 2020 21:49:10 +0000
Message-ID: <99901.c713159839@nixpkgs.nixlore.dev>
In-Reply-To: <99901@nixpkgs.nixlore.dev>
References: <99901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99901#issuecomment-713159839
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having a socket-activated dns server like resolved should help here. As systemd will buffer the requests whilst the server is down or restarting.

Unfortunately I do not consider resolved production ready in any sense. Also (in my case) unbound does proper systemd readiness indication and thus the startup ordering should be fine.

I have a WIP branch for rewriting the unbound expression in nixpkgs as currently it is just cr*p.
