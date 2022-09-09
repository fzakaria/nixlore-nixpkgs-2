From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knot-dns: 3.2.0 -> 3.2.1
Date: Fri, 09 Sep 2022 23:40:31 +0000
Message-ID: <190451.rc967541950@nixpkgs.nixlore.dev>
In-Reply-To: <190451.patch.997fb2b57093@nixpkgs.nixlore.dev>
References: <190451@nixpkgs.nixlore.dev> <190451.patch.997fb2b57093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190451#discussion_r967541950
X-GitHub-Login: SuperSandro2000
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

I am not really convinced on the usefulness of this.
