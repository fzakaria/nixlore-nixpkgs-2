From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: introduce roc-toolkit support
Date: Sat, 01 Jan 2022 18:22:19 +0000
Message-ID: <153087.rc777128033@nixpkgs.nixlore.dev>
In-Reply-To: <153087.rc777127072@nixpkgs.nixlore.dev>
References: <153087@nixpkgs.nixlore.dev> <153087.rc777127072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153087#discussion_r777128033
X-GitHub-Login: bgamari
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

> Is there a reason why this isn't simply part of `sconsFlags`?

Yes,  `$out` is set when `sconsFlags` is evaluated. I am far from the first one to handle this in this way. See, for instance, the `gpsd` derivation.
