From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Mon, 08 Jun 2020 15:54:42 +0000
Message-ID: <89674.rc436814144@nixpkgs.nixlore.dev>
In-Reply-To: <89674.rc436298893@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.rc436298893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r436814144
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -84,6 +92,11 @@ _EOF
>      sed -e 's/^[[:space:]]*\(meson\|ninja\|nasm\)[[:space:]]*= ToolProbe.*$//g' \
>          -e '/    ## Additional library and tool checks/,/    ## MinGW specific library and tool checks/d' \
>          -i make/configure.py
> +
> +    # Prevent the configure script from failing on Darwin if xcodebuild isn't
> +    # available, which it isn't in the Nix context. (The actual build goes fine
> +    # without xcodebuild.)
> +    sed -e '/xcodebuild = ToolProbe/s/abort=.\+)/abort=False)/' -i make/configure.py

I will open a bug report with upstream when I have a chance.
