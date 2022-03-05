From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bind: 9.16.25 -> 9.18.0
Date: Sat, 05 Mar 2022 14:27:07 +0000
Message-ID: <161427.rc820109959@nixpkgs.nixlore.dev>
In-Reply-To: <161427.patch.e994dc002cee@nixpkgs.nixlore.dev>
References: <161427@nixpkgs.nixlore.dev> <161427.patch.e994dc002cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161427#discussion_r820109959
X-GitHub-Login: asymmetric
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

@Luflosi if the error is ` configure: error: --with-gssapi requires yes|no|auto|/path/to/krb5-config`, couldn't you provide the path instead of removing it?
