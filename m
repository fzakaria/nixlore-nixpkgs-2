From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add module for maddy
Date: Fri, 17 Sep 2021 12:48:50 +0000
Message-ID: <137260.rc711026781@nixpkgs.nixlore.dev>
In-Reply-To: <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
References: <137260@nixpkgs.nixlore.dev> <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137260#discussion_r711026781
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/maddy.nix b/nixos/tests/maddy.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("maddy.service")
> +    machine.wait_for_open_port(143)
> +    machine.wait_for_open_port(587)
> +
> +    machine.succeed("${pkgs.coreutils}/bin/echo test | ${pkgs.maddy}/bin/maddyctl creds create postmaster@localhost")

Why not put coreutils and maddy in systemPackages?
