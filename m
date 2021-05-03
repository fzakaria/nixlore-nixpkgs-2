From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Mon, 03 May 2021 19:42:35 +0000
Message-ID: <120440.rc625321985@nixpkgs.nixlore.dev>
In-Reply-To: <120440.patch.762be5c86d51@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.patch.762be5c86d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r625321985
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/radicale.nix b/nixos/tests/radicale.nix
> @@ -1,140 +1,95 @@
> [...]
> +
> +    with subtest("Test web interface"):
> +        machine.succeed("curl --fail http://${user}:${password}@localhost:${port}/.web/")
> +
> +    with subtest("Test security"):
> +        output = machine.succeed("systemd-analyze security radicale.service")
> +        machine.log(output)
> +        assert output[-9:-1] == "SAFE :-}"

@mweinelt Maybe you wanna copy this.
