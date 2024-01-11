From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Thu, 11 Jan 2024 09:43:22 +0000
Message-ID: <209941.rc1448571446@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1448571446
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

```suggestion
    # Not sure why, but mlt needs to compile itself glaxnimate, instead of picking the parent project (that, admittingly, only contains the binary)
```
