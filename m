From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fail when `nixpkgs.config` is set with explicit `pkgs`, remove all `nixpkgs.config` usages in in-tree modules
Date: Mon, 02 Oct 2023 12:01:52 +0000
Message-ID: <257458.c1742888804@nixpkgs.nixlore.dev>
In-Reply-To: <257458@nixpkgs.nixlore.dev>
References: <257458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257458#issuecomment-1742888804
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The locate change doesn't work at all:

```
       error: attribute 'override' missing

       at /home/qyliss/src/nixpkgs/nixos/modules/misc/locate.nix:233:37:

          232|
          233|     environment.systemPackages = [ (cfg.locate.override { dbfile = cfg.output; }) ];
             |                                     ^
          234|
```

(Config is just `services.locate.enable = true;`.)
