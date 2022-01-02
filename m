From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipewire: introduce roc-toolkit support
Date: Sun, 02 Jan 2022 18:24:46 +0000
Message-ID: <153087.rc777240435@nixpkgs.nixlore.dev>
In-Reply-To: <153087.rc777238688@nixpkgs.nixlore.dev>
References: <153087@nixpkgs.nixlore.dev> <153087.rc777238688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153087#discussion_r777240435
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  sconsFlags =
> +    [ "--disable-sox"
> +      "--disable-tests" ] ++
> +    lib.optional (!libunwindSupport) "--disable-libunwind" ++
> +    lib.optional (!pulseaudioSupport) "--disable-pulseaudio" ++
> +    (if openfecSupport

Sigh, indeed I fixed this locally but apparently neglected to push. Sorry about that!
