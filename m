From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: minor fixes for `nixos-build-vms(8)`
Date: Thu, 12 Aug 2021 21:58:19 +0000
Message-ID: <133675.rc688112485@nixpkgs.nixlore.dev>
In-Reply-To: <133675.patch.1ba3f7927f9a@nixpkgs.nixlore.dev>
References: <133675@nixpkgs.nixlore.dev> <133675.patch.1ba3f7927f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133675#discussion_r688112485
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

would it be possible to render this somewhere else, instead? I'd not be totally unhappy, if we could keep this entry-point here minimal, so that we ca evolve a (single) consistent api, here.  Maybe, `nixos-build-vms` could build a(nother) wrapper around the (single) entry point?
