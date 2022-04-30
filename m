From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sat, 30 Apr 2022 11:52:00 +0000
Message-ID: <167249.rc862347411@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.6faf0f3b6598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r862347411
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/whoogle-search.nix b/nixos/modules/services/networking/whoogle-search.nix
> @@ -0,0 +1,124 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ whoogle-search ];
> +
> +      preStart = ''
> +        mkdir -m 0750 -p ${cfg.dataDir}
> +        cp -r ${whoogle-search}/${pkgs.python3.sitePackages}/app/static_runtime ${cfg.dataDir}/static
> +        chown -R ${cfg.user}:${cfg.group} ${cfg.dataDir}
> +      '';

The `mkdir` and `chown` commands here can easily fail. The `preStart` script isn't run as `root` so it is easy to pass values which cause this to fail. You're better off only creating the directory if the user leaves the default value, which your logic already handles. Just drop the `mkdir` and `chown` here and you're good to go.

Also... are we absolutely sure the `cp` is required here? Is there no other way to satisfy the software by specifying the path through environment variables, patching, etc...? If not, use `ln -fs` instead of `cp`.
