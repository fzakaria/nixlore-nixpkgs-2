From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-resolved: add mdns support option
Date: Fri, 20 Jan 2023 20:23:03 +0000
Message-ID: <211169.rc1083015684@nixpkgs.nixlore.dev>
In-Reply-To: <211169.rc1074035882@nixpkgs.nixlore.dev>
References: <211169@nixpkgs.nixlore.dev> <211169.rc1074035882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211169#discussion_r1083015684
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -48,6 +48,20 @@ in
>        '';
>      };
>  
> +    services.resolved.mdns = mkOption {
> +      default = "true";
> +      example = "false";

MulticastDNS is enabled by default by [systemd](https://github.com/systemd/systemd/blob/d84bdadb434c1c07a9dd548f757ada0e2909262f/meson_options.txt#L324-L327) (so this module needs to set `default = true` for compatibility).

However, that's only the global option. There's also a [per-network setting](https://www.freedesktop.org/software/systemd/man/systemd.network.html#MulticastDNS=), which defaults to false, that needs to be enabled as well.

`resolvectl` output on a vanilla nixos vm with `services.resolved.enable = true`:
```
Global
           Protocols: +LLMNR +mDNS -DNSOverTLS DNSSEC=allow-downgrade/supported
    resolv.conf mode: stub
Fallback DNS Servers: 1.1.1.1#cloudflare-dns.com 8.8.8.8#dns.google
                      1.0.0.1#cloudflare-dns.com 8.8.4.4#dns.google
                      2606:4700:4700::1111#cloudflare-dns.com
                      2001:4860:4860::8888#dns.google
                      2606:4700:4700::1001#cloudflare-dns.com
                      2001:4860:4860::8844#dns.google

Link 2 (eth0)
Current Scopes: LLMNR/IPv4 LLMNR/IPv6
     Protocols: -DefaultRoute +LLMNR -mDNS -DNSOverTLS
                DNSSEC=allow-downgrade/supported
```
