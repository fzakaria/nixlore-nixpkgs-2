From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: 0.14 -> 0.15, add update-script
Date: Mon, 11 Oct 2021 07:43:06 +0000
Message-ID: <140702.rc725865010@nixpkgs.nixlore.dev>
In-Reply-To: <140702.rc724480680@nixpkgs.nixlore.dev>
References: <140702@nixpkgs.nixlore.dev> <140702.rc724480680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140702#discussion_r725865010
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -22,4 +22,10 @@ buildPythonApplication rec {
> [...]
>      maintainers = with maintainers; [ jdbaldry ];
>    };
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;
> +    };
> +  };

> First this belongs before meta because meta is always last

I missed that, sorry! Fixed in [d23f195b → 3ff3ec98](https://github.com/NixOS/nixpkgs/compare/d23f195b56226c450a865c1b0cbba665ed4f0edb..3ff3ec989cd9f7d7d426d3591bf9202323416b53).

> and second you can just use nix-update which does not require any code changes.

Thanks for the tip! I still want to provide a value in `passthru.updateScript`, so bots like @r-ryantm can update this package automatically.
