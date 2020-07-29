From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dual-function-keys: init at 1.1.0
Date: Wed, 29 Jul 2020 07:37:56 +0000
Message-ID: <94097.rc462099629@nixpkgs.nixlore.dev>
In-Reply-To: <94097.patch.ea7e4b3486be@nixpkgs.nixlore.dev>
References: <94097@nixpkgs.nixlore.dev> <94097.patch.ea7e4b3486be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94097#discussion_r462099629
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix b/pkgs/tools/inputmethods/interception-tools/dual-function-keys.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  prePatch = ''
> +    substituteInPlace config.mk --replace \
> +      '/usr/include/libevdev-1.0' \
> +      "$(pkg-config --cflags libevdev | cut -c 3-)"
> +  '';
> +
> +  installPhase = ''

What about `installFlags = [ "DESTDIR=$(out)" ];`?
