From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ulogd: init at 2.0.8
Date: Mon, 26 Dec 2022 21:27:34 +0000
Message-ID: <207453.rc1057347789@nixpkgs.nixlore.dev>
In-Reply-To: <207453.rc1057341528@nixpkgs.nixlore.dev>
References: <207453@nixpkgs.nixlore.dev> <207453.rc1057341528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207453#discussion_r1057347789
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ulogd.nix b/nixos/tests/ulogd.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    with subtest("Ulogd is running"):
> +        machine.succeed("pgrep ulogd >&2")
> +
> +    # All packets show up twice in the logs
> +    with subtest("Logs are collected"):
> +        machine.succeed("ping -f 127.0.0.1 -c 5 >&2")
> +        machine.succeed("sleep 2")

`[ sgmls-license iso-entities-license ]` (replacing with their proper standard identifiers) is fine IMHO
