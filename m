From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: introduce roc-toolkit support
Date: Sat, 01 Jan 2022 17:51:20 +0000
Message-ID: <153087.rc777126105@nixpkgs.nixlore.dev>
In-Reply-To: <153087.patch.702c31a6ace6@nixpkgs.nixlore.dev>
References: <153087@nixpkgs.nixlore.dev> <153087.patch.702c31a6ace6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153087#discussion_r777126105
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libpulseaudio
> +  ];
> +
> +  sconsFlags =
> +    [ "--disable-sox"
> +      "--disable-tests" ] ++
> +    lib.optional (libunwind == null) "--disable-libunwind" ++
> +    lib.optional (libpulseaudio == null) "--disable-pulseaudio" ++

Add boolean flags for optional features to the derivation inputs instead of checking for null dependencies, i.e. `withPulseaudio ? true`. Again check the pipewire derivation for reference.
