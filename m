From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evcc: init at 0.107.0; nixos/evcc: init; nixos/tests/evcc: init
Date: Wed, 28 Jul 2021 07:08:02 +0000
Message-ID: <131475.rc678032292@nixpkgs.nixlore.dev>
In-Reply-To: <131475.rc677526822@nixpkgs.nixlore.dev>
References: <131475@nixpkgs.nixlore.dev> <131475.rc677526822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131475#discussion_r678032292
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/evcc.nix b/nixos/tests/evcc.nix
> @@ -0,0 +1,68 @@
> [...]
> +    machine.wait_for_open_port(7070)
> +
> +    machine.succeed(
> +        "curl --fail http://localhost:7070"
> +    )
> +
> +    with subtest("Check systemd hardening"):
> +        output = machine.execute("systemd-analyze security evcc.service | grep -v '✓'")[1]

But still if systemd-analyze adds new checks it should not break the service. For the same reason we don't enable flake8 linting as upgrading it, can break perfectly fine packages.
