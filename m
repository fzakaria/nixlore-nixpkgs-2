From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-toolchain: use which instead of patching with sed
Date: Fri, 30 Oct 2020 15:04:52 +0000
Message-ID: <102136.rc515165394@nixpkgs.nixlore.dev>
In-Reply-To: <102136.patch.12d1b76db844@nixpkgs.nixlore.dev>
References: <102136@nixpkgs.nixlore.dev> <102136.patch.12d1b76db844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102136#discussion_r515165394
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/remarkable/remarkable-toolchain/default.nix b/pkgs/development/tools/misc/remarkable/remarkable-toolchain/default.nix
> @@ -1,36 +1,34 @@
> [...]
>      file
> +    which
>    ];
>  
> -  unpackCmd = "mkdir src; install $curSrc src/install-toolchain.sh";
> -
> -  dontBuild = true;
> +  phases = [ "patchPhase" "installPhase" ];

I think overriding `phases` is considered a bad idea
