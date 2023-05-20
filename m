From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gotosocial: init
Date: Sat, 20 May 2023 09:41:15 +0000
Message-ID: <232862.rc1199588694@nixpkgs.nixlore.dev>
In-Reply-To: <232862.patch.45ffb3351448@nixpkgs.nixlore.dev>
References: <232862@nixpkgs.nixlore.dev> <232862.patch.45ffb3351448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232862#discussion_r1199588694
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "-w"
> +    "-X main.Version=${version}"
> +  ];
> +
> +  postInstall = ''
> +    tar xf ${web-assets}
> +    mkdir -p $out/share
> +    mv web $out/share/

The folder name `web` could cause a collision in a linkfarm/lfs. I commonly see other packages use a folder name that match the package, i.e. `$out/share/gotosocial`
