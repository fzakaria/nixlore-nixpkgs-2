From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: minor fixes for `nixos-build-vms(8)`
Date: Fri, 13 Aug 2021 23:29:23 +0000
Message-ID: <133675.rc688825566@nixpkgs.nixlore.dev>
In-Reply-To: <133675.rc688112485@nixpkgs.nixlore.dev>
References: <133675@nixpkgs.nixlore.dev> <133675.rc688112485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133675#discussion_r688825566
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -186,6 +186,12 @@ rec {
> [...]
>            --set testScript "$out/test-script" \
>            --set vlans '${toString vlans}'
> +
> +        ln -s ${testDriver}/bin/nixos-test-driver $out/bin/nixos-run-vms
> +        wrapProgram $out/bin/nixos-run-vms \
> +          --set startScripts "''${vmStartScripts[*]}" \
> +          --set testScript "${pkgs.writeText "start-all" "start_all(); join_all();"}" \
> +          --set vlans '${toString vlans}'

this is an actual improvement! nice! yep, that's completely fine, since it retains a semantically nice and clean ux for the end-user... (and also triggers the necessary questions while reading the code)
