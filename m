From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxgw-fonts: init
Date: Mon, 16 Feb 2026 02:07:05 +0000
Message-ID: <471872.rc2810377909@nixpkgs.nixlore.dev>
In-Reply-To: <471872.patch.62664e2ee64e@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev> <471872.patch.62664e2ee64e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872#discussion_r2810377909
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260216020705.x-ntss7ArQ2KqCfedjpibJjHNcoqs8dfHCB5OLWUpVc@z>

> diff --git a/pkgs/data/fonts/lxgw-fonts/default.nix b/pkgs/data/fonts/lxgw-fonts/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +              runHook postInstall
> +            '';
> +
> +        meta = (args.meta or { }) // {
> +          homepage = "https://github.com/lxgw/${repoName}";
> +          platforms = lib.platforms.all;
> +          maintainers = with lib.maintainers; [ chillcicada ];
> +        };

So that you can override from specific series if you want.

```suggestion
        meta = {
          homepage = "https://github.com/lxgw/${repoName}";
          platforms = lib.platforms.all;
          maintainers = with lib.maintainers; [ chillcicada ];
        } // (args.meta or { });
```
