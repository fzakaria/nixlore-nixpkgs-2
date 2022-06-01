From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: Allow raw JSON configs
Date: Wed, 01 Jun 2022 19:00:28 +0000
Message-ID: <153142.c1144021283@nixpkgs.nixlore.dev>
In-Reply-To: <153142@nixpkgs.nixlore.dev>
References: <153142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153142#issuecomment-1144021283
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue today looking into caddy.
Using this workaround in the meantime:
```
services.caddy = {
  enable = true;
  adapter = "''";
  configFile = pkgs.writeText "Caddyfile" (builtins.toJSON {
    apps = { ... };
  });
};
```
