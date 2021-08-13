From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: minor fixes for `nixos-build-vms(8)`
Date: Fri, 13 Aug 2021 12:23:09 +0000
Message-ID: <133675.rc688471754@nixpkgs.nixlore.dev>
In-Reply-To: <133675.rc688112485@nixpkgs.nixlore.dev>
References: <133675@nixpkgs.nixlore.dev> <133675.rc688112485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133675#discussion_r688471754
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

> E.g. only adding it to $out if nixos-build-vms is used rather than an "actual" VM test?

Oh, if that was possible, I would indeed favor it.

The reason is that I think we shouldn't broadly advertise an interface through its existence in a place where I have a feeling "less is more".

As the author of this refacor I got a pretty good sense of the situations we can get in if there is a "convolution of interfaces".

So I'm just worried, in principle, that if it's here (instead of there), then over the eons of times undesired ideas might sneak in into this or downstream code (again) and slowly destructure the code into minestrone soup.

On the other hand, calling site interfaces ("$out if nixos-build-vms") are a beautiful thing, to avoid this.

If I couldn't convince you, I'm fine, but if I could, I'm happy too. :smile:

PS: a possible counter argument: "minestrone is delicious" ;-)
