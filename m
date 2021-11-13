From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsbsms: init at 2.0.2 and 2.3.0
Date: Sat, 13 Nov 2021 22:01:06 +0000
Message-ID: <145154.rc748770676@nixpkgs.nixlore.dev>
In-Reply-To: <145154.patch.d73c2f3a0e77@nixpkgs.nixlore.dev>
References: <145154@nixpkgs.nixlore.dev> <145154.patch.d73c2f3a0e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145154#discussion_r748770676
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsbsms/common.nix b/pkgs/development/libraries/libsbsms/common.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    inherit homepage;
> +    description = "Subband sinusoidal modeling library for time stretching and pitch scaling audio";
> +    maintainers =  with lib.maintainers; [ yuu ];

```suggestion
    maintainers =  with lib.maintainers; [ yuu ];
    platforms = lib.platforms.all;
```

Otherwise this seems to fail to trigger build in some tools (e.g.: `nixpkgs-review`).
