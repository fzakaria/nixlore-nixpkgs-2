From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] testers.testGraphical: add
Date: Wed, 28 Sep 2022 10:16:28 +0000
Message-ID: <156613.rc982219026@nixpkgs.nixlore.dev>
In-Reply-To: <156613.patch.6b2e76915c17@nixpkgs.nixlore.dev>
References: <156613@nixpkgs.nixlore.dev> <156613.patch.6b2e76915c17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156613#discussion_r982219026
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -15,4 +15,33 @@
> [...]
> +        def cage_running():
> +          machine.require_unit_state("cage-tty1.service", "active")
> +
> +
> +        machine.wait_for_unit("cage-tty1.service")
> +        with cage_running:
> +            machine.wait_until_succeeds("pgrep -f ${command}")
> +            machine.wait_for_text("${expectedText}", verbose=True)

This needs escaping. We should to solve this "once and for all" with a new `variables` test option, that takes any json object and turns it into variables that are brought into the script's scope.
