From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver on darwin: patch library loading, run more tests
Date: Thu, 25 Aug 2022 05:43:46 +0000
Message-ID: <188194.rc954523458@nixpkgs.nixlore.dev>
In-Reply-To: <188194.rc954337984@nixpkgs.nixlore.dev>
References: <188194@nixpkgs.nixlore.dev> <188194.rc954337984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188194#discussion_r954523458
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
> @@ -39,6 +50,13 @@ unwrapped = stdenv.mkDerivation rec {
> [...]
>      # We need that to use wrapped executable and correct config file.
>      sed '/^ExecStart=/d' -i systemd/kresd@.service.in
> +
> +    # On x86_64-darwin loading by soname fails to find the libs, surprisingly.
> +    # Even though they should already be loaded and they're in RPATH, too.
> +    for f in daemon/lua/{kres,zonefile}.lua; do
> +      substituteInPlace "$f" \
> +        --replace "ffi.load("    "ffi.load('${lib.getLib knot-dns}/lib/' .. "

I can go back there, as I wasn't sure.  The intention was to improve readability, as the line has lots of punctuation.
