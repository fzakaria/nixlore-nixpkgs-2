From: "Frenzie" <Frenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] koreader: build from source
Date: Mon, 20 Jun 2022 12:50:58 +0000
Message-ID: <178320.rc901628121@nixpkgs.nixlore.dev>
In-Reply-To: <178320.patch.97a81b8d85a4@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev> <178320.patch.97a81b8d85a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320#discussion_r901628121
X-GitHub-Login: Frenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -1,50 +1,160 @@
> [...]
>  
> -  dontConfigure = true;
> -  dontBuild = true;
> +  dontUseCmakeConfigure = true;
> +
> +  # this prevents koreader from doing a "git reset --hard"
> +  preBuild = ''
> +    rm -rf .git

I suspect this might have some trouble running at the moment?

https://github.com/koreader/koreader/blob/bd89ab30bd8de003f4c8e2434eb627762206887c/Makefile#L83
