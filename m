From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Sat, 11 May 2024 16:30:03 +0000
Message-ID: <259275.rc1597474240@nixpkgs.nixlore.dev>
In-Reply-To: <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev> <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#discussion_r1597474240
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -35,7 +42,34 @@ buildGoModule {
> [...]
> +
> +    go generate
> +    go mod vendor
> +  '';
> +
> +  modInstallPhase = ''
> +    mv -t vendor go.mod go.sum
> +    cp -r --reflink=auto vendor "$out"

`--reflink=auto` is superfluous, it is the default since coreutils 9.
It seems that buildGoModule uses this flag too, whatever.
