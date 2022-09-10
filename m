From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knot-dns: 3.2.0 -> 3.2.1
Date: Sat, 10 Sep 2022 08:42:21 +0000
Message-ID: <190451.rc967621112@nixpkgs.nixlore.dev>
In-Reply-To: <190451.rc967541950@nixpkgs.nixlore.dev>
References: <190451@nixpkgs.nixlore.dev> <190451.rc967541950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190451#discussion_r967621112
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-dns/default.nix b/pkgs/servers/dns/knot-dns/default.nix
> @@ -63,6 +58,19 @@ stdenv.mkDerivation rec {
> [...]
> +      ''
> +        for libname in libngtcp2 ${lib.optionalString stdenv.isLinux "libbpf"}; do
> +          echo "Checking for $libname:"
> +          ldd '${knot-dns.bin}/bin/knotd' | grep -F "$libname"
> +          echo "OK"
> +        done
> +        touch "$out"
> +      '';

I don't feel strongly about that.  I wasn't sure, but I'd do similar checks manually on updates of `knot-dns` or these dependencies, so I thought why not automate them (ofBorg) and also make it easier for me (`nix build -f. knot-dns.tests`).  I don't expect they'd have... noticeable cons, even if the pros are minor.
