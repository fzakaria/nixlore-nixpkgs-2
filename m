From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: init module
Date: Sat, 10 Sep 2022 23:44:25 +0000
Message-ID: <189269.rc967716132@nixpkgs.nixlore.dev>
In-Reply-To: <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
References: <189269@nixpkgs.nixlore.dev> <189269.patch.bbf5ba11b488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189269#discussion_r967716132
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ntfy-sh.nix b/nixos/tests/ntfy-sh.nix
> @@ -0,0 +1,21 @@
> [...]
> +    machine.wait_for_unit("multi-user.target")
> +
> +    machine.succeed(f"curl -d '{msg}' localhost:80/test")
> +
> +    notif = machine.succeed("curl -s localhost:80/test/json?poll=1 | jq '.message'")
> +
> +    if notif != f'"{msg}"\n':
> +      raise Exception(f"Wrong message: '{notif}', expected '{msg}'")

Use `assert msg in notif, 'Wrong message'`
