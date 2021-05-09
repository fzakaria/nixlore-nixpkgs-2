From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: some http3 module fixes
Date: Sun, 09 May 2021 20:21:08 +0000
Message-ID: <121880.rc628938295@nixpkgs.nixlore.dev>
In-Reply-To: <121880.patch.122331d2b9ce@nixpkgs.nixlore.dev>
References: <121880@nixpkgs.nixlore.dev> <121880.patch.122331d2b9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121880#discussion_r628938295
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -254,7 +254,7 @@ let
>            # UDP listener for **QUIC+HTTP/3
>            listen ${addr}:${toString port} http3 reuseport;
>            # Advertise that HTTP/3 is available
> -          add_header Alt-Svc 'h3=":443"';
> +          add_header Alt-Svc 'h3-29=":443"; ma=86400';

You should probably explain what is fixed by this and how.
