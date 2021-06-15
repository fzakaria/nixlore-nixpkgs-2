From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests/plotinus, or NixOS environment variables can not be merged
Date: Tue, 15 Jun 2021 18:49:55 +0000
Message-ID: <122244.c861749223@nixpkgs.nixlore.dev>
In-Reply-To: <122244@nixpkgs.nixlore.dev>
References: <122244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122244#issuecomment-861749223
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we did
```nix
environment.variables = mapAttrs (_: toList) config.environment.sessionVariables;
```
instead?

This seems to work at least for the use case of #126832.
