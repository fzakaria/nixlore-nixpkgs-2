From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Tue, 08 Mar 2022 20:30:16 +0000
Message-ID: <163009.rc822045406@nixpkgs.nixlore.dev>
In-Reply-To: <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r822045406
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nbd.nix b/nixos/tests/nbd.nix
> @@ -0,0 +1,90 @@
> [...]
> +          mkCreateSmallFileService { path = "/vault-pub.disk"; };
> +        ## `vault-priv.disk` is accessible only from localhost.
> +        ## It's also a loopback device to test exporting /dev/...
> +        systemd.services.create-priv-file =
> +          mkCreateSmallFileService { path = "/vault-priv.disk"; loop = true; };
> +
> +        # Needed only for nbd-client used in the tests.
> +        environment.systemPackages = [ pkgs.nbd ];

why not `programs.nbd.enable = true`?
