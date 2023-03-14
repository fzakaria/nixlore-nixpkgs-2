From: "jedevc" <jedevc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: add developer-guy to maintainers list, upgrade docker-buildx to 0.10.4
Date: Tue, 14 Mar 2023 09:16:30 +0000
Message-ID: <221023.rc1135229290@nixpkgs.nixlore.dev>
In-Reply-To: <221023.rc1134601194@nixpkgs.nixlore.dev>
References: <221023@nixpkgs.nixlore.dev> <221023.rc1134601194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221023#discussion_r1135229290
X-GitHub-Login: jedevc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "docker";
>      repo = "buildx";
>      rev = "v${version}";
> -    sha256 = "sha256-nJR+wpWa7y8Mq6WWj1ZH/FRCtar40XP2fwyl1hMgELI=";
> +    sha256 = "sha256-hYEFboZa6RGiy0wr7NEWaf5KCz/O7KGXTc6c9hMmoXk=";
>    };

Yikes, looks like those buildx tests change behavior depending on the presence of the `SOURCE_DATE_EPOCH` environment variable (we have special handling of it to work towards more reproducible docker builds).

I've opened an upstream PR: https://github.com/docker/buildx/pull/1675.
