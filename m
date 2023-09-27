From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 27 Sep 2023 01:03:45 +0000
Message-ID: <247256.rc1337920326@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1337874920@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1337874920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1337920326
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -143,6 +143,9 @@ stdenv.mkDerivation rec {
>      + ''
>      moveToOutput lib/cmake "$dev"
>      rm -f $out/.bin-unwrapped/qpaeq # this is packaged by the "qpaeq" package now, because of missing deps
> +
> +    mkdir -p $config
> +    cp config.h $config

I will drop this pulseaudio part, I am actually waiting for that pulseaudio PR to get merged to touch in this.
