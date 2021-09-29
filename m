From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: Set a writable lockdir
Date: Wed, 29 Sep 2021 05:19:18 +0000
Message-ID: <138548.rc718160761@nixpkgs.nixlore.dev>
In-Reply-To: <138548.rc718133332@nixpkgs.nixlore.dev>
References: <138548@nixpkgs.nixlore.dev> <138548.rc718133332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138548#discussion_r718160761
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lirc/default.nix b/pkgs/development/libraries/lirc/default.nix
> @@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
>      "--with-systemdsystemunitdir=$(out)/lib/systemd/system"
>      "--enable-uinput" # explicit activation because build env has no uinput
>      "--enable-devinput" # explicit activation because build env has no /dev/input
> +    "--with-lockdir=/run/lirc/lock" # /run/lock is not writable for 'lirc' user

I'd like to do that, but the path is compiled into the software (see [serial.c#L21](https://github.com/queezle42/lirc/blob/master/lib/serial.c#L21)).
