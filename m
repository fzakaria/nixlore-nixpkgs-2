From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: include and utilize systemd service from upstream
Date: Thu, 25 Nov 2021 02:56:12 +0000
Message-ID: <147305.rc756537868@nixpkgs.nixlore.dev>
In-Reply-To: <147305.patch.97e0158a719f@nixpkgs.nixlore.dev>
References: <147305@nixpkgs.nixlore.dev> <147305.patch.97e0158a719f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147305#discussion_r756537868
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -1,8 +1,16 @@
> [...]
> +  dist = fetchFromGitHub {
> +    owner = "caddyserver";
> +    repo = "dist";
> +    rev = "v${version}";
> +    sha256 = "sha256-EXs+LNb87RWkmSWvs8nZIVqRJMutn+ntR241gqI7CUg=";
> +  };
> +in
>  buildGoModule rec {

detail: since you extracted version, I'm not sure we need rec anymore. it's optional of course, but might be good to remove it.
