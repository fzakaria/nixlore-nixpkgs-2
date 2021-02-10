From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/uptermd: init
Date: Wed, 10 Feb 2021 23:44:04 +0000
Message-ID: <112682.rc574165454@nixpkgs.nixlore.dev>
In-Reply-To: <112682.rc574126627@nixpkgs.nixlore.dev>
References: <112682@nixpkgs.nixlore.dev> <112682.rc574126627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112682#discussion_r574165454
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
> @@ -0,0 +1,81 @@
> [...]
> +          Port the server will listen on.
> +        '';
> +      };
> +
> +      listenAddress = mkOption {
> +        type = types.str;
> +        default = "127.0.0.1";
> +        example = "[::]";

In both cases (listenAddress = "0.0.0.0", listenAddress = "[::]") the uptermd process opens its sockets to both protocols.
```
# ss -tlpn | grep upterm
LISTEN 0      4096                       *:2222             *:*    users:(("uptermd",pid=996,fd=3))
```

In case that the process only listens to one protocol, "[::]" (IPv6) would be more preferable, because the Linux kernel is able to represent incoming IPv4 connections as IPv6 connections. This is called [IPv4-mapped IPv6 addresses](https://tools.ietf.org/html/rfc3493#section-3.7).
