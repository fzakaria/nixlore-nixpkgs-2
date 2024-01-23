From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Tue, 23 Jan 2024 10:26:32 +0000
Message-ID: <259275.rc1463051238@nixpkgs.nixlore.dev>
In-Reply-To: <259275.rc1463001643@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev> <259275.rc1463001643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#discussion_r1463051238
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -35,7 +42,34 @@ buildGoModule {
>      "-X github.com/caddyserver/caddy/v2.CustomVersion=${version}"
>    ];
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [ gnused installShellFiles ];

Wouldn't gnused be needed to ensure `-i` works on darwin and bsd? There are some flag incompatibilities: https://stackoverflow.com/questions/5694228/sed-in-place-flag-that-works-both-on-mac-bsd-and-linux
