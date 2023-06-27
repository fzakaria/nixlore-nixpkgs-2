From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: set extraDomainNames for acme
Date: Tue, 27 Jun 2023 20:54:50 +0000
Message-ID: <239982.c1610198608@nixpkgs.nixlore.dev>
In-Reply-To: <239982@nixpkgs.nixlore.dev>
References: <239982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239982#issuecomment-1610198608
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The acme module is needed because the service FOO which uses those certs needs to get notified when the certs are renewed.

Wouldn't it make sense to just have `caddy` ping your mail server when new certificates are available? It looks like @emilylange already had some thoughts and comments on that in https://github.com/caddyserver/caddy/issues/3643.

Really the `useACMEHost` was added a workaround to avoid building `caddy` with plugins. I'm not sure if it is a good idea to expand it much or not 🤔

What do you think @emilylange?
