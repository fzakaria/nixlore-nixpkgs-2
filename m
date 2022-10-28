From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/rl-2211: add new option overrideStrategy
Date: Fri, 28 Oct 2022 21:54:29 +0000
Message-ID: <198336.rc1008527185@nixpkgs.nixlore.dev>
In-Reply-To: <198336.patch.fa269d4e0d2a@nixpkgs.nixlore.dev>
References: <198336@nixpkgs.nixlore.dev> <198336.patch.fa269d4e0d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198336#discussion_r1008527185
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -279,6 +279,11 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  
>  - The `networking.wireguard` module now can set the mtu on interfaces and tag its packets with an fwmark.
>  
> +- The option `overrideStrategy` was added to systemd unit definition to allow systemd template instance definition in NixOS.
> +  If set to `asDropin` the unit definition is stored as drop-in file instead of a unit file.
> +  So you are able to specify e.g. following service `systemd-nspawn@machine` as an extention to the service `systemd-nspawn@`.
> +  See also example in fixed issue (NixOS's systemd abstraction doesn't work with systemd template units)[https://github.com/NixOS/nixpkgs/issues/80933].

```suggestion
- The option `overrideStrategy` was added to the different systemd unit options (`systemd.services.<name>`, `systemd.sockets.<name>`, …) to allow enforcing the creation of a dropin file, rather than the main unit file, by setting it to `asDropin`.
- This is useful in cases where the existence of the main unit file is not known to Nix at evaluation time, for example when the main unit file is provided by adding a package to `systemd.packages`.
- See the fix proposed in [NixOS's systemd abstraction doesn't work with systemd template units](https://github.com/NixOS/nixpkgs/issues/135557#issuecomment-1295392470) for an example.
