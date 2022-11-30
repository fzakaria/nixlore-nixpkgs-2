From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.freenet: init
Date: Wed, 30 Nov 2022 11:19:09 +0000
Message-ID: <203733.rc1035845136@nixpkgs.nixlore.dev>
In-Reply-To: <203733.rc1035834140@nixpkgs.nixlore.dev>
References: <203733@nixpkgs.nixlore.dev> <203733.rc1035834140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203733#discussion_r1035845136
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freenet.nix b/nixos/tests/freenet.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    machine.start()
> +    machine.wait_for_unit("freenet.service")
> +    machine.wait_for_open_port(8888)
> +    machine.wait_until_succeeds("curl -sfL http://localhost:8888/ | grep Freenet")
> +    machine.succeed("systemctl stop freenet")

Is it not possible, that during the shutdown, the service complains and exits with non-zero, which then would be caught here?
