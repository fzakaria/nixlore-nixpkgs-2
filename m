From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Miniflux: PostgreSQL server is forced to be local
Date: Sun, 10 Jan 2021 02:27:28 +0000
Message-ID: <108386.c757401646@nixpkgs.nixlore.dev>
In-Reply-To: <108386@nixpkgs.nixlore.dev>
References: <108386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108386#issuecomment-757401646
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed this issue for you, but require you to test it: https://github.com/NixOS/nixpkgs/pull/108906.

As a quick fix to specify your own database host/credentials you should adjust your configuration to this:
```
services.miniflux = {
  config = {
    DATABASE_URL = pkgs.lib.mkForce "postgresql://username:password@host/database";
    LISTEN_ADDR = "localhost:8080";
  };
  enable = true;
};
```

Note that this won't prevent a `postgresql` database from starting on your system, though - hence you should really test my PR so we can merge it :+1:
