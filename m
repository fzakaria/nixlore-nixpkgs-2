From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] koreader: build from source
Date: Tue, 21 Jun 2022 00:06:34 +0000
Message-ID: <178320.rc902059255@nixpkgs.nixlore.dev>
In-Reply-To: <178320.rc901628121@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev> <178320.rc901628121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320#discussion_r902059255
X-GitHub-Login: ghost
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

I posted this draft as a PoC of successfully defeating the automatic-download routines, which it does.
