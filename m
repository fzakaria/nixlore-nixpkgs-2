From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: minor fixes for `nixos-build-vms(8)`
Date: Fri, 13 Aug 2021 11:22:38 +0000
Message-ID: <133675.rc688439606@nixpkgs.nixlore.dev>
In-Reply-To: <133675.rc688112485@nixpkgs.nixlore.dev>
References: <133675@nixpkgs.nixlore.dev> <133675.rc688112485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133675#discussion_r688439606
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

Not sure if I'm misunderstanding you, but since it's a symlink to the test-driver it's (more or less) a wrapper already, correct?

Do you have a better place in mind already? E.g. only adding it to `$out` if `nixos-build-vms` is used rather than an "actual" VM test? Not sure if I like that (for consistency reasons), but I'd like to understand what you have in mind for now :)
