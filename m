From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Wed, 29 Mar 2023 10:30:55 +0000
Message-ID: <221851.rc1151727784@nixpkgs.nixlore.dev>
In-Reply-To: <221851.rc1151712909@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev> <221851.rc1151712909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#discussion_r1151727784
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -204,50 +288,60 @@ let
> [...]
> -    thisAttr = "postgresql_15";
> -    inherit self;
> -  };
> -}
> +in self:
> +  let packages = mkPackages self; in
> +  packages
> +  // self.lib.mapAttrs'

`genAttrs` is not applicable here trivially because you cannot modify the names with it, i.e. `genAttrs [ "foo" "bar" ] (const 1)` gives you `{ foo = 1; bar = 1; }`.

Also, I think that `genAttrs (map (x: "${x}_jit") (attrNames packages)) (postgres: ...)` is more complex than the current solution.
