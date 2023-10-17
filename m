From: "crschnick" <crschnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Tue, 17 Oct 2023 02:54:02 +0000
Message-ID: <259855.rc1361452951@nixpkgs.nixlore.dev>
In-Reply-To: <259855.rc1360500153@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.rc1360500153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1361452951
X-GitHub-Login: crschnick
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

Your suggested method would definitely look better, but I want to keep the current one with the absolute path to the executable and icon mainly because all other packages like for AUR also do it this way. This approach makes the installation more encapsulated and I can install an xpipe package with multiple package managers on the same system without them interfering too much. (I mainly do this for testing)
