From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jack-autoconnect: init at unstable-2021-02-01
Date: Sat, 16 Jul 2022 17:38:16 +0000
Message-ID: <181678.rc922703559@nixpkgs.nixlore.dev>
In-Reply-To: <181678.rc922617998@nixpkgs.nixlore.dev>
References: <181678@nixpkgs.nixlore.dev> <181678.rc922617998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181678#discussion_r922703559
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jack-autoconnect/default.nix b/pkgs/applications/audio/jack-autoconnect/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  buildInputs = [ qtbase libjack2 ];
> +  nativeBuildInputs = [ pkg-config qmake ];
> +
> +  installPhase = ''
> +    mkdir -p -- "$out/bin"
> +    cp -- jack_autoconnect "$out/bin"

@unclechu They just seem extraneous to me, especially the `--`. If I may ask, is there a reason you added them, did the phase break unless they were there?
