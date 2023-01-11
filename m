From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Wed, 11 Jan 2023 21:59:33 +0000
Message-ID: <209941.rc1067497841@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1065635196@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1065635196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1067497841
X-GitHub-Login: tobiasBora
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

@turion so I got some feedbacks from MLT: they won't do anything themself but are open to PR. Regarding glaxnimate, they want to refactor the project to provide explicit small reusable libraries, but so far they had no time to do it. So for now I don't think they want to change their build system to include libraries that won't be available anymore after the refactorization.  So I guess the simplest is to keep it as it until glaxnimate provides a clean library, and then we can do PR for MLT.
