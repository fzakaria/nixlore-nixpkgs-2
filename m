From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Tue, 04 Jul 2023 16:01:01 +0000
Message-ID: <240183.rc1252192543@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.81b55891f7d8@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.81b55891f7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1252192543
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/demesdraw/default.nix b/pkgs/development/python-modules/demesdraw/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    scipy
> +  ];
> +
> +  postPatch = ''
> +    # remove coverage arguments to pytest
> +    sed -i '/--cov/d' setup.cfg
> +  '';
> +

```suggestion

  env.MPLBACKEND = lib.optionalString stdenv.isDarwin "Agg";
  
```
It seems matplotlib backend caused an above error.
