From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc_1: drop
Date: Sun, 30 Oct 2022 15:24:33 +0000
Message-ID: <198637.rc1008882749@nixpkgs.nixlore.dev>
In-Reply-To: <198637.patch.d7788c73037f@nixpkgs.nixlore.dev>
References: <198637@nixpkgs.nixlore.dev> <198637.patch.d7788c73037f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198637#discussion_r1008882749
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9236,10 +9236,9 @@ with pkgs;
> [...]
>  
> -  inherit (callPackage ../tools/networking/miniupnpc
> -            { inherit (darwin) cctools; })
> -    miniupnpc_1 miniupnpc_2;
> -  miniupnpc = miniupnpc_1;
> +  miniupnpc = callPackage ../tools/networking/miniupnpc {
> +    inherit (darwin) cctools;
> +  };

Should there be a throws here for miniupnpc_1 explaining it's eol and unmaintained instead of just removing it?
