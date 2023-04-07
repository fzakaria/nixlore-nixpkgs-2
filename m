From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rke2:init at 1.26.3+rke2r1
Date: Fri, 07 Apr 2023 13:42:26 +0000
Message-ID: <224120.rc1160710303@nixpkgs.nixlore.dev>
In-Reply-To: <224120.rc1160351461@nixpkgs.nixlore.dev>
References: <224120@nixpkgs.nixlore.dev> <224120.rc1160351461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224120#discussion_r1160710303
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-MC3INsuXV2JmazdXOAAslFlApvql6uOnOkWV8u0diOw=";
> +  };
> +
> +  vendorHash = "sha256-W9Phc1JYa3APAKvI34RWqMy4xfmwgX3BaOh4bQYFEnU=";
> +
> +  subPackages = [ "." ];
> +
> +  ldflags = [ "-s" "-w" "-X=main.VERSION=v${version}" ];

Yeah, so if you run `rke2 --version` it currently shows "dev" as the version, but the above suggestion made it show the actually correct version number

I don't have a hard preference on it (so I'd say it's probably mergeable either way because someone will probably open an issue if they care that much), just though you were wanting it to show up
