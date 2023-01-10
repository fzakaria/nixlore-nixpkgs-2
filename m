From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Tue, 10 Jan 2023 11:00:41 +0000
Message-ID: <209941.rc1065634029@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1065634029
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/qt-5.nix b/pkgs/development/libraries/mlt/qt-5.nix
> @@ -55,7 +58,11 @@ mkDerivation rec {
>      ladspa-sdk
>      ladspaPlugins
>      rubberband
> -  ];
> +  ] ++ lib.optionals enableGlaxnimate ([
> +    # Enable glaxnimate https://github.com/NixOS/nixpkgs/issues/209923;
> +    glaxnimate
> +    # Not sure why, but mlt needs to compile itself glaxinate, instead of picking the parent project (that, admitingly, only contains the binary)

These two lines are somewhat contradictory: Either you rebuild glaxnimate here, or you use the build input.
