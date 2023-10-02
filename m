From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fit-trackee: init at 0.7.15
Date: Mon, 02 Oct 2023 21:30:00 +0000
Message-ID: <227869.rc1343182791@nixpkgs.nixlore.dev>
In-Reply-To: <227869.patch.5e3fc68fd4a4@nixpkgs.nixlore.dev>
References: <227869@nixpkgs.nixlore.dev> <227869.patch.5e3fc68fd4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227869#discussion_r1343182791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq/default.nix b/pkgs/development/python-modules/dramatiq/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    "test_rabbitmq_broker_connections_are_lazy"
> +    "test_rabbitmq_process_100k_messages_with_cli"
> +    "test_rabbitmq_process_10k_fib_with_cli"
> +    "test_rabbitmq_process_1k_latency_with_cli"
> +  ] ++ (lib.optionals stdenv.isDarwin [
> +    # Takes too long for darwin ofborg
> +    "test_retry_exceptions_can_specify_a_delay"
> +  ]);

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
    # Takes too long for darwin ofborg
    "test_retry_exceptions_can_specify_a_delay"
  ];
```
those are optional
