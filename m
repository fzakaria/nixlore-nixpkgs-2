From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Sat, 03 Oct 2020 00:09:36 +0000
Message-ID: <89674.rc499094450@nixpkgs.nixlore.dev>
In-Reply-To: <89674.rc498973913@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.rc498973913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r499094450
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -76,15 +71,26 @@ _EOF
> [...]
> -
>      # Force using nixpkgs dependencies
>      sed -i '/MODULES += contrib/d' make/include/main.defs
>      sed -e 's/^[[:space:]]*\(meson\|ninja\|nasm\)[[:space:]]*= ToolProbe.*$//g' \
>          -e '/    ## Additional library and tool checks/,/    ## MinGW specific library and tool checks/d' \
>          -i make/configure.py
> -  '';
> +  '' + (if stdenv.isDarwin then ''

Thanks, I thought there was probably a more elegant way to do that.
