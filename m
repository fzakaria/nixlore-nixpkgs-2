From: "cspiegel" <cspiegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gargoyle: 2019.1.1 -> 2023.1
Date: Fri, 03 Mar 2023 21:13:40 +0000
Message-ID: <218565.rc1125015584@nixpkgs.nixlore.dev>
In-Reply-To: <218565.patch.f622e4edd9b1@nixpkgs.nixlore.dev>
References: <218565@nixpkgs.nixlore.dev> <218565.patch.f622e4edd9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218565#discussion_r1125015584
X-GitHub-Login: cspiegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
> @@ -1,68 +1,52 @@
> [...]
> -    mkdir -p "$out/share/applications"
> -    cp garglk/gargoyle.desktop "$out/share/applications"
> -    mkdir -p "$out/share/icons/hicolor/32x32/apps"
> -    cp garglk/gargoyle-house.png "$out/share/icons/hicolor/32x32/apps"
> +  # Fix the paths in .pc, even though it's unclear if these .pc are really useful.
> +  postFixup = ''
> +    substituteInPlace "$out"/lib/pkgconfig/garglk.pc \
> +      --replace '=''${prefix}//' '='

(Gargoyle maintainer here)

I think the .pc file is generally not useful (and I'd say the same about the headers and `libgarglkmain.a` as well: those aren't used at runtime). They can all be safely removed.

I probably should never have had Gargoyle install any "development" files, or at least not by default. I suspect nobody actually uses them. It's not _totally_ useless: if you're developing a new interpreter and want to use Gargoyle, it's marginally easier when things are installed like this, but that's a niche use-case, and you can easily build Gargoyle yourself and point your build system to that.  For the general use-case, it's just extraneous.

I've already got a local branch that makes the installation of development files optional, off by default, so for the next major release this likely won't even be an issue. I did it before the 2023.1 release, but too close to feel comfortable including it there.
