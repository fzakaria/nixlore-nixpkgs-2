From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Thu, 30 Jun 2022 20:54:34 +0000
Message-ID: <179522.rc911437503@nixpkgs.nixlore.dev>
In-Reply-To: <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r911437503
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,43 +1,50 @@
> [...]
> +    "-X github.com/abiosoft/colima/config.appVersion=${version}"
> +  ];
>  
> -  preConfigure = ''
> -    ldflags="-X github.com/abiosoft/colima/config.appVersion=${version}
> -              -X github.com/abiosoft/colima/config.revision=$(cat .git-revision)"
> +  preBuild = ''
> +    ldflags+=" -X github.com/abiosoft/colima/config.revision=$(cat .git-revision)"

I think it's better to define ldflags in one place rather than two like I did it before.
