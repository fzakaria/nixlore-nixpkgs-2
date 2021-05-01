From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/jellyfin: enhanced test
Date: Sat, 01 May 2021 13:21:07 +0000
Message-ID: <120548.rc624509452@nixpkgs.nixlore.dev>
In-Reply-To: <120548.patch.2ab88a31fe10@nixpkgs.nixlore.dev>
References: <120548@nixpkgs.nixlore.dev> <120548.patch.2ab88a31fe10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120548#discussion_r624509452
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
> @@ -1,16 +1,151 @@
> [...]
> +
> +        machine.wait_for_unit("jellyfin.service")
> +        machine.wait_for_open_port(8096)
> +        machine.succeed("curl --fail http://localhost:8096/")
> +
> +        time.sleep(1)
> +
> +        health = machine.succeed("curl --fail http://localhost:8096/health")

Maybe

```suggestion
        machine.wait_until_succeeds("curl --fail http://localhost:8096/health | grep Healthy")
```

instead - and drop the time.sleep above.
