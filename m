From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabridge,yabridgectl: init at 3.0.0
Date: Sat, 09 Jan 2021 18:27:32 +0000
Message-ID: <108835.rc554457302@nixpkgs.nixlore.dev>
In-Reply-To: <108835.rc554444231@nixpkgs.nixlore.dev>
References: <108835@nixpkgs.nixlore.dev> <108835.rc554444231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108835#discussion_r554457302
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    # tomlplusplus examples and tests don't build with winegcc
> +    "-Dtomlplusplus:BUILD_EXAMPLES=disabled"
> +    "-Dtomlplusplus:BUILD_TESTS=disabled"
> +  ];
> +
> +  installPhase = ''
> +    install -dm755 "$out/bin"
> +    install yabridge-{host,group}.exe{,.so} "$out/bin"

:+1:  This currently installs 4 files at once though.
