From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-gamesdk: init at 3.2.1
Date: Sun, 29 Jan 2023 08:19:27 +0000
Message-ID: <213321.rc1089896804@nixpkgs.nixlore.dev>
In-Reply-To: <213321.rc1089892708@nixpkgs.nixlore.dev>
References: <213321@nixpkgs.nixlore.dev> <213321.rc1089892708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213321#discussion_r1089896804
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/discord-gamesdk/default.nix b/pkgs/development/libraries/discord-gamesdk/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    autoPatchelfHook
> +  ];
> +
> +  installPhase =
> +    ''runHook preInstall
> +    mkdir -p $out/lib
> +    install -Dm555 lib/${stdenv.hostPlatform.uname.processor}/discord_game_sdk${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/discord_game_sdk${stdenv.hostPlatform.extensions.sharedLibrary}
> +    runHook postInstall'';

Applied in latest push.
