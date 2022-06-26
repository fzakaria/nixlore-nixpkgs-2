From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improving NixOS support of flake
Date: Sun, 26 Jun 2022 18:33:30 +0000
Message-ID: <178837.c1166610552@nixpkgs.nixlore.dev>
In-Reply-To: <178837@nixpkgs.nixlore.dev>
References: <178837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178837#issuecomment-1166610552
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> plus the `mkIf (self ? rev)` part, which avoids an error if the repo is dirty.

Alright, that passes the threshold for me.

> a standard module

Something for e.g. `{ system.nixos.configurationRevisionFromFlake = self; }`?

A more opinionated solution could be built on top of that in the form of `nixosSystem { flake = self; }` which could then also set `specialArgs.flake`, so that configs can do `imports = [ flake.nixosModules.foo ];`, but that seems like scope creep and it'd need more discussion. It also its own pitfalls, as `nixosModules` modules that reference the `flake` module argument can not be used outside the flake without the perhaps surprising behavior that `flake` isn't the original flake, if at all defined.
(There's nothing quite as simple and powerful as the lexical scope, whereas `specialArgs`/`_module.args` are more like global state in some regards.)
