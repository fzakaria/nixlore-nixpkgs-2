From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-team: 1.7.0 -> 1.8.0
Date: Sun, 20 Nov 2022 15:19:40 +0000
Message-ID: <201972.rc1027307004@nixpkgs.nixlore.dev>
In-Reply-To: <201972.rc1027252184@nixpkgs.nixlore.dev>
References: <201972@nixpkgs.nixlore.dev> <201972.rc1027252184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201972#discussion_r1027307004
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -1,49 +1,39 @@
> [...]
> +  nativeBuildInputs = [
> +    go-mockery
> +    installShellFiles
> +  ];
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  preBuild = ''
> +    ${go-mockery}/bin/${go-mockery.meta.mainProgram} --dir=src/ --all --keeptree

I found it [here](https://github.com/hekmekk/git-team/blob/main/Makefile#L48) except I used the mockery binary directly instead of using Docker.
