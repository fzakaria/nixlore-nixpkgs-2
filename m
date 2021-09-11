From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rabbitmq: add manager plugin option
Date: Sat, 11 Sep 2021 19:59:01 +0000
Message-ID: <136143.rc706663272@nixpkgs.nixlore.dev>
In-Reply-To: <136143.patch.d1f62099c1ac@nixpkgs.nixlore.dev>
References: <136143@nixpkgs.nixlore.dev> <136143.patch.d1f62099c1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136143#discussion_r706663272
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rabbitmq.nix b/nixos/tests/rabbitmq.nix
> @@ -19,5 +22,6 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>      machine.wait_until_succeeds(
>          'su -s ${pkgs.runtimeShell} rabbitmq -c "rabbitmqctl status"'
>      )
> +    machine.wait_for_open_port("15672")

Does this part of the test use the management plugin?
