From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix rabbitmq config decryption
Date: Mon, 26 Sep 2022 12:23:36 +0000
Message-ID: <192620.rc979960617@nixpkgs.nixlore.dev>
In-Reply-To: <192620.patch.98a38209f1db@nixpkgs.nixlore.dev>
References: <192620@nixpkgs.nixlore.dev> <192620.patch.98a38209f1db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192620#discussion_r979960617
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rabbitmq.nix b/nixos/tests/rabbitmq.nix
> @@ -23,5 +50,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>          'su -s ${pkgs.runtimeShell} rabbitmq -c "rabbitmqctl status"'
>      )
>      machine.wait_for_open_port(15672)
> +    machine.wait_until_succeeds(
> +        '${pkgs.rabbitmq-java-client}/bin/PerfTest --time 10 --uri amqp://alice:dJT8isYu6t0Xb6u56rPglSj1vK51SlNVlXfwsRxw@localhost'

How did you generate `dJT8isYu6t0Xb6u56rPglSj1vK51SlNVlXfwsRxw`? How does it relate to password and config key and password?
