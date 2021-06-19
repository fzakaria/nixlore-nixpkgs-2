From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: 0.10.1 -> 0.11.3
Date: Sat, 19 Jun 2021 20:59:16 +0000
Message-ID: <127457.rc654839576@nixpkgs.nixlore.dev>
In-Reply-To: <127457.patch.507d17e2c801@nixpkgs.nixlore.dev>
References: <127457@nixpkgs.nixlore.dev> <127457.patch.507d17e2c801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127457#discussion_r654839576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
> @@ -1,42 +1,35 @@
> [...]
> -  ];
> -
>    vendorSha256 = null;
>  
>    doCheck = false;
>  
> -  subPackages = [ "." ];
> +  buildFlagsArray = [ "-ldflags=-X main.version=${version} -X main.distribution=nix" ];

Please use ldflags instead.
