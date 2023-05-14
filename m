From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: 2.2.2 -> 3.0.1
Date: Sun, 14 May 2023 13:51:28 +0000
Message-ID: <231301.rc1193151471@nixpkgs.nixlore.dev>
In-Reply-To: <231301.patch.3d6d1d4d6b51@nixpkgs.nixlore.dev>
References: <231301@nixpkgs.nixlore.dev> <231301.patch.3d6d1d4d6b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231301#discussion_r1193151471
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nerd-font-patcher/default.nix b/pkgs/applications/misc/nerd-font-patcher/default.nix
> @@ -1,36 +1,38 @@
> [...]
>    installPhase = ''
> -    mkdir -p $out/bin $out/share/nerd-font-patcher
> -    install -Dm755 font-patcher $out/bin/nerd-font-patcher
> -    cp -ra src/glyphs $out/share/nerd-font-patcher
> +    mkdir -p $out/bin $out/share/nerd-font-patcher $out/bin
> +    install -Dm755 nerdpatcher/font-patcher $out/bin/nerd-font-patcher
> +    cp -ra nerdpatcher/src/glyphs $out/share/nerd-font-patcher
> +    cp -ra nerdpatcher/bin $out/bin/bin

the bin directory contains a script directory with Python classes. Please copy them to a lib directory.
