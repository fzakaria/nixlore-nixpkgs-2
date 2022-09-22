From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Thu, 22 Sep 2022 13:58:38 +0000
Message-ID: <191922.rc977692902@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r977692902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/karma/default.nix b/pkgs/servers/monitoring/karma/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  ];
> +
> +  patchPhase = ''
> +    # Since we're using node2nix packages, the NODE_INSTALL hook isn't needed in the makefile
> +    sed -i -e 's/$(NODE_INSTALL)//g' ./ui/Makefile
> +
> +    sed -i -e 's~NODE_PATH    := $(shell npm bin)~NODE_PATH    := ./node_modules~g' ./ui/Makefile
> +    sed -i -e 's~NODE_MODULES := $(shell dirname `npm bin`)~NODE_MODULES := ./~g' ./ui/Makefile

```suggestion
    sed -i \
      -e 's/$(NODE_INSTALL)//g' ./ui/Makefile \
      -e 's~NODE_PATH    := $(shell npm bin)~NODE_PATH    := ./node_modules~g' \
      -e 's~NODE_MODULES := $(shell dirname `npm bin`)~NODE_MODULES := ./~g'
```
