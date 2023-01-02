From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: fix build
Date: Mon, 02 Jan 2023 13:57:10 +0000
Message-ID: <208723.rc1060048579@nixpkgs.nixlore.dev>
In-Reply-To: <208723.rc1059991472@nixpkgs.nixlore.dev>
References: <208723@nixpkgs.nixlore.dev> <208723.rc1059991472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208723#discussion_r1060048579
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -258,6 +258,7 @@ in
>          PrivateNetwork = false;
>        };
>        environment = env;
> +      after = [ "paperless-scheduler.service" ];

Sure. Should I change the other systemd-units as well? (I just orientated the ordering by the existing units..)
