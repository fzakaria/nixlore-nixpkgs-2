From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Wed, 29 Mar 2023 10:17:20 +0000
Message-ID: <221851.rc1151712909@nixpkgs.nixlore.dev>
In-Reply-To: <221851.patch.9f2b4357c144@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev> <221851.patch.9f2b4357c144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#discussion_r1151712909
X-GitHub-Login: ajs124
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

This could use `genAttrs` (maybe over `attrValues packages`) , but I'm not sure that would actually make the code better.
