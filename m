From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: minor fixes for `nixos-build-vms(8)`
Date: Fri, 13 Aug 2021 13:59:28 +0000
Message-ID: <133675.rc688536683@nixpkgs.nixlore.dev>
In-Reply-To: <133675.rc688112485@nixpkgs.nixlore.dev>
References: <133675@nixpkgs.nixlore.dev> <133675.rc688112485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133675#discussion_r688536683
X-GitHub-Login: Ma27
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

Since I use `nixos-build-vms(8)` rather frequently as a maintainer to reproduce bugs or to test modules, I have a fairly strong opinion about it, but the test-driver itself can work without `nixos-run-vms` as well (in other words: no strong opinion about).

I'll check today if there's a reasonably trivial way to implement this and if yes, I'd just make that change.
