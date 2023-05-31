From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add optional support for XOAUTH2 authentication method
Date: Wed, 31 May 2023 09:52:40 +0000
Message-ID: <235148.rc1211397379@nixpkgs.nixlore.dev>
In-Reply-To: <235148.rc1211342599@nixpkgs.nixlore.dev>
References: <235148@nixpkgs.nixlore.dev> <235148.rc1211342599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235148#discussion_r1211397379
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
> @@ -20,10 +21,16 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ pkg-config perl ]
> +    ++ lib.optionals withCyrusSaslXoauth2 [ makeWrapper ];
>    buildInputs = [ openssl db cyrus_sasl zlib ]
>      ++ lib.optionals stdenv.isDarwin [ Security ];
>  
> +  postInstall = lib.optionalString withCyrusSaslXoauth2 ''
> +    wrapProgram "$out/bin/mbsync" \
> +        --prefix SASL_PATH : "${cyrus_sasl}/lib/sasl2:${cyrus-sasl-xoauth2}/lib/sasl2"

Sure. And by doing that, I figured out that the `${cyrus_sasl}/lib/sasl2` part is not needed at all, becasue `cyrus_sasl` it has no `lib/sasl2` (originally, I copied it from some issue discussion). However, I kept the call to `makeSearchPath` for the case more libraries will be needed in the future.

The PR is updated.
