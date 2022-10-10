From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/systemd-networkd-ipv6-prefix-delegation: Migrate ISP to kea
Date: Mon, 10 Oct 2022 01:19:21 +0000
Message-ID: <195295.rc990871295@nixpkgs.nixlore.dev>
In-Reply-To: <195295.patch.5f20362a4ab5@nixpkgs.nixlore.dev>
References: <195295@nixpkgs.nixlore.dev> <195295.patch.5f20362a4ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195295#discussion_r990871295
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -22,58 +22,104 @@ import ./make-test-python.nix ({pkgs, ...}: {
> [...]
> +                name = pkgs.writeShellScript "kea-run-hooks" ''
> +                  export PATH="${lib.makeBinPath (with pkgs; [ coreutils iproute2 ])}"
> +
> +                  set -euxo pipefail
> +
> +                  leases6_committed() {
> +                    ip -6 route replace $LEASES6_AT0_ADDRESS/$LEASES6_AT0_PREFIX_LEN via $QUERY6_REMOTE_ADDR dev $QUERY6_IFACE_NAME
> +                    ip -6 route replace $LEASES6_AT1_ADDRESS/$LEASES6_AT1_PREFIX_LEN via $QUERY6_REMOTE_ADDR dev $QUERY6_IFACE_NAME

This is a bit rough, since it just assumes two prefixes (IA_NA & IA_PD) were committed, but it works.
