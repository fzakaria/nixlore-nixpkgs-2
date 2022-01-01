From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: introduce roc-toolkit support
Date: Sat, 01 Jan 2022 18:07:53 +0000
Message-ID: <153087.rc777127072@nixpkgs.nixlore.dev>
In-Reply-To: <153087.patch.702c31a6ace6@nixpkgs.nixlore.dev>
References: <153087@nixpkgs.nixlore.dev> <153087.patch.702c31a6ace6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153087#discussion_r777127072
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

Is there a reason why this isn't simply part of `sconsFlags`? Also consider [doing what the godot derivation is doing for scons options](https://github.com/NixOS/nixpkgs/blob/db2ad441370111db38a7d5e52cf74857a0502860/pkgs/development/tools/godot/default.nix#L71).
