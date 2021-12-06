From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Endless sky: 0.9.12 -> 0.9.14
Date: Mon, 06 Dec 2021 19:48:32 +0000
Message-ID: <145044.rc763330534@nixpkgs.nixlore.dev>
In-Reply-To: <145044.rc762495511@nixpkgs.nixlore.dev>
References: <145044@nixpkgs.nixlore.dev> <145044.rc762495511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145044#discussion_r763330534
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endless-sky/default.nix b/pkgs/games/endless-sky/default.nix
> @@ -4,24 +4,23 @@
> [...]
> -      url = "https://github.com/endless-sky/endless-sky/commit/bc3cab5992694547f9c6c067b5579ef06224781b.patch";
> -      sha256 = "0v3913jyzhh1d81dxv738kcd3xhh7mrl06qnmj7a3ya2xd9pq4dk";
> -    })
>      ./fixes.patch
>    ];
>  
> +  preBuild = ''
> +    export AR="${stdenv.cc.targetPrefix}gcc-ar"

Because that's what it would use by default, and fails because of missing LTO plugins.
