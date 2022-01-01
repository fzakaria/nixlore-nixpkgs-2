From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: introduce roc-toolkit support
Date: Sat, 01 Jan 2022 22:38:10 +0000
Message-ID: <153087.rc777144572@nixpkgs.nixlore.dev>
In-Reply-To: <153087.rc777127072@nixpkgs.nixlore.dev>
References: <153087@nixpkgs.nixlore.dev> <153087.rc777127072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153087#discussion_r777144572
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    lib.optional (libunwind == null) "--disable-libunwind" ++
> +    lib.optional (libpulseaudio == null) "--disable-pulseaudio" ++
> +    (if openfec == null
> +       then ["--disable-openfec"]
> +       else [ "--with-libraries=${openfec}/lib"
> +              "--with-openfec-includes=${openfec.dev}/include" ]);
> +
> +  preConfigure = ''

Handling the nix side of things might be cleaner that way, but it is your call. If that method can't handle all options needed here then the benefits are indeed dubious.
