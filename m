From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Tue, 23 Jan 2024 10:31:44 +0000
Message-ID: <259275.rc1463057835@nixpkgs.nixlore.dev>
In-Reply-To: <259275.rc1463001643@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev> <259275.rc1463001643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#discussion_r1463057835
X-GitHub-Login: Mayeu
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

Yes, `sed -i` without an explicit extension (`-i.bak`) won't work on macOS. So we either have to keep `gnused`, or change the sed command on line 49.
