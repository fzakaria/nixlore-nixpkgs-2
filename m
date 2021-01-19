From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentabletdriver: 0.4.2 -> 0.5.0
Date: Tue, 19 Jan 2021 16:44:19 +0000
Message-ID: <109966.rc560322246@nixpkgs.nixlore.dev>
In-Reply-To: <109966.rc560222822@nixpkgs.nixlore.dev>
References: <109966@nixpkgs.nixlore.dev> <109966.rc560222822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109966#discussion_r560322246
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/opentabletdriver.nix b/nixos/tests/opentabletdriver.nix
> @@ -20,8 +20,9 @@ import ./make-test-python.nix ( { pkgs, ... }: {
> [...]
>        machine.wait_for_unit("opentabletdriver.service", "alice")
>  
> -      machine.succeed("cat /etc/udev/rules.d/30-opentabletdriver.rules")
> +      machine.succeed("cat /etc/udev/rules.d/99-opentabletdriver.rules")
>        # Will fail if service is not running
> -      machine.succeed("otd detect")
> +      # TODO: Failing since v0.5.0, needs to investigate
> +      # machine.succeed("otd --version")

The daemon now checks if the connection from a client is coming from the same user that started the daemon, so ensuring that the `otd` command is ran as `alice` did the trick.
