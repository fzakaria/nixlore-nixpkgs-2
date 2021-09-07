From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invidious: init
Date: Tue, 07 Sep 2021 17:54:14 +0000
Message-ID: <136993.rc703717371@nixpkgs.nixlore.dev>
In-Reply-To: <136993.patch.fa0bfdbe0906@nixpkgs.nixlore.dev>
References: <136993@nixpkgs.nixlore.dev> <136993.patch.fa0bfdbe0906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136993#discussion_r703717371
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/invidious.nix b/nixos/tests/invidious.nix
> @@ -0,0 +1,81 @@
> [...]
> +          };
> +        };
> +        # Normally not needed because when connecting to postgres over TCP/IP
> +        # the database is most likely on another host.
> +        systemd.services.invidious = {
> +          after = [ "postgresql.service" ];
> +          requires = [ "postgresql.service" ];
> +        };

I don’t know if there should be a mechanism in the module to avoid the service not being available when the database is not reachable at start (like automatic restarts) or if that is something left up to the user to deal with.
