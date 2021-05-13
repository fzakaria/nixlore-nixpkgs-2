From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Thu, 13 May 2021 17:38:40 +0000
Message-ID: <121777.rc631984814@nixpkgs.nixlore.dev>
In-Reply-To: <121777.rc631958740@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev> <121777.rc631958740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#discussion_r631984814
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dendrite.nix b/nixos/tests/dendrite.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +    testScript = ''
> +      start_all()
> +
> +      with subtest("start the homeserver"):
> +          homeserver.succeed(
> +              "/run/current-system/specialisation/running/bin/switch-to-configuration test >&2"
> +          )

This is actually necessary for the test to wait until the service is started, removing it causes the test to fail with

`Exception: unit "dendrite.service" is inactive and there are no pending jobs`
