From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Wed, 16 Aug 2023 12:29:56 +0000
Message-ID: <249211.rc1295822727@nixpkgs.nixlore.dev>
In-Reply-To: <249211.rc1295764491@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev> <249211.rc1295764491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#discussion_r1295822727
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/influxdb2.nix b/nixos/tests/influxdb2.nix
> @@ -0,0 +1,33 @@
> [...]
> +      machine.wait_for_unit("influxdb2.service")
> +
> +      out = machine.succeed("influx org list ${tokenArg}")
> +      assert "default" in out
> +
> +      out = machine.succeed("influx bucket list ${tokenArg} --org default")
> +      assert "default" in out
> +    '';

Technically only for the UI, but the session token is technically a fully fledged api token with most permissions. I've added as short curl invocation to make sure it's set correctly.
