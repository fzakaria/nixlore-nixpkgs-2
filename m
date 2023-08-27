From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sun, 27 Aug 2023 16:17:30 +0000
Message-ID: <203433.rc1306689783@nixpkgs.nixlore.dev>
In-Reply-To: <203433.rc1306573692@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.rc1306573692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1306689783
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-media-types.nix b/nixos/tests/nginx-media-types.nix
> @@ -0,0 +1,26 @@
> [...]
> +  testScript = ''
> +    machine.start()
> +
> +    machine.wait_for_unit("nginx")
> +    machine.wait_for_open_port(80)
> +
> +    # Checking for duplicate media.types
> +    machine.fail("journalctl --unit nginx --grep 'duplicate extension'")

Can only be checked by running the nginx server. I don't know any other way.
