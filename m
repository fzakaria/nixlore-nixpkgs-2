From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Tue, 17 Oct 2023 09:00:49 +0000
Message-ID: <259855.rc1361770889@nixpkgs.nixlore.dev>
In-Reply-To: <259855.rc1360500153@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.rc1360500153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1361770889
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    mkdir -p $out/opt/$pkg
> +    cp -r ./ $out/opt/$pkg
> +
> +    mkdir -p "$out/usr/bin"
> +    ln -s "$out/opt/$pkg/cli/bin/xpipe" "$out/usr/bin/$pkg"
> +
> +    mkdir -p "$out/usr/share/applications"
> +    cp -r "${desktopItem}/share/applications/" "$out/usr/share/"

I won't make this a blocker, but I find this reasoning is a bit weird. The package isn't in nixpkgs for developers to test them with multiple package managers, they are there for normal users to use them. I'd keep them in mind as the target audience when making these decisions, and rather use stuff like overlays and overrides for any special needs.

I also don't really get the encapsulation issues given that we have the nix store which encapsulates stuff very well, but I guess an argument could be made for broken environments.
