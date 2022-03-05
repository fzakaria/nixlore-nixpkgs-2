From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bind: 9.16.25 -> 9.18.0
Date: Sat, 05 Mar 2022 15:28:29 +0000
Message-ID: <161427.rc820116286@nixpkgs.nixlore.dev>
In-Reply-To: <161427.rc820109959@nixpkgs.nixlore.dev>
References: <161427@nixpkgs.nixlore.dev> <161427.rc820109959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161427#discussion_r820116286
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
> @@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
>      "--with-aes"
>    ] ++ lib.optional stdenv.isLinux "--with-libcap=${libcap.dev}"
>      ++ lib.optional enableSeccomp "--enable-seccomp"
> -    ++ lib.optional enableGSSAPI "--with-gssapi=${libkrb5.dev}"
> +    ++ lib.optional enableGSSAPI "--with-gssapi"

When I made this PR I looked at the build log of the two versions and determined that the configure script is properly detecting the dependency as before, so this is fine. Nevertheless I changed it to now specify the dependency explicitly again.
