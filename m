From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boot.initrd.network.tailscale.enable
Date: Sat, 03 Dec 2022 20:02:58 +0000
Message-ID: <204249.rc1038865995@nixpkgs.nixlore.dev>
In-Reply-To: <204249.rc1038751822@nixpkgs.nixlore.dev>
References: <204249@nixpkgs.nixlore.dev> <204249.rc1038751822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204249#discussion_r1038865995
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-tailscale.nix b/nixos/modules/system/boot/initrd-tailscale.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    # Add Tailscale and ip binaries to the initrd
> +    # The shared libraries are required for DNS resolution
> +    boot.initrd.extraUtilsCommands = ''
> +      copy_bin_and_libs ${pkgs.tailscale}/bin/tailscale
> +      copy_bin_and_libs ${pkgs.iproute2}/bin/ip
> +
> +      cp -pv ${pkgs.glibc}/lib/libresolv.so.2 $out/lib

I have a (hacky and not quite ready for OSS-ing) Tailscale-in-initrd module working, and I'm using:
```nix
  let
      iptables-static = pkgs.iptables.overrideAttrs (old: {
        dontDisableStatic = true;
        configureFlags = (lib.remove "--enable-shared" old.configureFlags) ++ [
          "--enable-static"
          "--disable-shared"
        ];
      });
  in {
        boot.initrd.availableKernelModules = [
          "ip6_tables"
          "ip6t_rpfilter"
          "ip_tables"
          "ipt_rpfilter"
          "libcrc32c"
          "nf_conntrack"
          "nf_conntrack_netlink"
          "nf_defrag_ipv4"
          "nf_defrag_ipv6"
          "nf_nat"
          "nf_reject_ipv4"
          "nf_reject_ipv6"
          "nf_tables"
          "nft_chain_nat"
          "nft_compat"
          "nfnetlink"
          "nft_compat"
          "tun"
          "x_tables"
          "xt_LOG"
          "xt_MASQUERADE"
          "xt_addrtype"
          "xt_comment"
          "xt_conntrack"
          "xt_mark"
          "xt_multiport"
          "xt_pkttype"
          "xt_tcpudp"
        ];
        # [...]
        boot.initrd.extraUtilsCommands = ''
          copy_bin_and_libs ${pkgs.tailscale}/bin/.tailscaled-wrapped
          copy_bin_and_libs ${pkgs.tailscale}/bin/.tailscale-wrapped
          copy_bin_and_libs ${pkgs.iproute}/bin/ip
          copy_bin_and_libs ${iptables-static}/bin/iptables
          copy_bin_and_libs ${iptables-static}/bin/ip6tables
          copy_bin_and_libs ${iptables-static}/bin/xtables-legacy-multi
          copy_bin_and_libs ${iptables-static}/bin/xtables-nft-multi
        '';
  };
```

This may be slightly more than what is required, but still... it works!
