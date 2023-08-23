From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddyfile gets created differently in unstable compared to 23.05
Date: Wed, 23 Aug 2023 22:44:29 +0000
Message-ID: <249698.c1690741045@nixpkgs.nixlore.dev>
In-Reply-To: <249698@nixpkgs.nixlore.dev>
References: <249698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249698#issuecomment-1690741045
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I am not sure whether this is a general issue deep in the merging order of the nixos module system when using `disabledModules`, I at least know how to workaround it.

You can simply force the order via
```nix
services.caddy.extraConfig = lib.mkBefore (builtins.readFile ./extra-caddy.conf);
```
for now.

I'll probably file an PR tomorrow or so that fixes this in the caddy module itself by using `lib.mkAfter` in https://github.com/NixOS/nixpkgs/blob/49f76fea56b505da7837466b7e54ffddea9dcd06/nixos/modules/services/web-servers/caddy/default.nix#L343

Very interesting issue/edge case. Thanks for reporting!
