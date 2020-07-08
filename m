From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-tool: Init at unstable-2020-05-19
Date: Wed, 08 Jul 2020 07:55:59 +0000
Message-ID: <92657.rc451353221@nixpkgs.nixlore.dev>
In-Reply-To: <92657.rc451315531@nixpkgs.nixlore.dev>
References: <92657@nixpkgs.nixlore.dev> <92657.rc451315531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92657#discussion_r451353221
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cc-tool/default.nix b/pkgs/development/tools/misc/cc-tool/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libusb1 boost autoconf libtool automake ];
> +
> +  configurePhase = ''
> +    ./bootstrap
> +    ./configure prefix=$out
> +  '';

`autoreconfHook` works, done.
