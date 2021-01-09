From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/gitea: add cache option
Date: Sat, 09 Jan 2021 14:43:29 +0000
Message-ID: <108848.c757261194@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848#issuecomment-757261194
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.gitea.cache.<name>.enable` should always default to false, then we can leave out `services.gitea.cache.<name>.unixSocket` and just configure the unix socket as a sane default when `services.gitea.cache."redis.enable = true`. So either `gitea.cache.memcache.enable` or `gitea.cache.redis.enable` can be true.
