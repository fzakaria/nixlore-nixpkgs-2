From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Tue, 23 Jan 2024 09:48:48 +0000
Message-ID: <259275.rc1463001643@nixpkgs.nixlore.dev>
In-Reply-To: <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev> <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#discussion_r1463001643
X-GitHub-Login: SuperSandro2000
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

```suggestion
  nativeBuildInputs = [ installShellFiles ];
```
gnused is part of stdenv and does not need to be added
