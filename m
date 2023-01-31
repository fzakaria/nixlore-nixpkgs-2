From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.48.0 -> 0.49.1
Date: Tue, 31 Jan 2023 08:59:36 +0000
Message-ID: <213681.rc1091629135@nixpkgs.nixlore.dev>
In-Reply-To: <213681.rc1091602629@nixpkgs.nixlore.dev>
References: <213681@nixpkgs.nixlore.dev> <213681.rc1091602629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213681#discussion_r1091629135
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/update.nix b/pkgs/servers/misc/navidrome/update.nix
> @@ -22,7 +22,7 @@ writeScript "update-navidrome" ''
>    tempDir=$(mktemp -d)
>    cp $src/ui/package.json $src/ui/package-lock.json $tempDir
>    cd $tempDir
> -  node2nix -l package-lock.json -c node-composition.nix
> +  node2nix -d -l package-lock.json -c node-composition.nix

The "react-scripts" dependency is needed to build. Upstream moved this dependency to the "devDependencies" section in package.json. But "devDependencies" only get installed with the "-d" option in node2nix. So that had to be added.

https://github.com/navidrome/navidrome/commit/b1b081e3d80
