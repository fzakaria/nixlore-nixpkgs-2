From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sat, 26 Aug 2023 22:47:04 +0000
Message-ID: <203433.rc1306573692@nixpkgs.nixlore.dev>
In-Reply-To: <203433.patch.402e0aef7046@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev> <203433.patch.402e0aef7046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#discussion_r1306573692
X-GitHub-Login: SuperSandro2000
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

Not so super happy with this, we are essentially relying on a warning which wouldn't be triggered in an ideal world and if this test would fail, the software could actually be in a better state

Also a vm test for this seems excessive. Is there no way we can check this file with other means by just running a command?
