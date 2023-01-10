From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Tue, 10 Jan 2023 15:38:30 +0000
Message-ID: <209941.rc1065936996@nixpkgs.nixlore.dev>
In-Reply-To: <209941.r1242464300@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.r1242464300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1065936996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/qt-5.nix b/pkgs/development/libraries/mlt/qt-5.nix
> @@ -65,7 +72,7 @@ mkDerivation rec {
>      # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
>      "-DCMAKE_SKIP_BUILD_RPATH=ON"
>      "-DMOD_OPENCV=ON"
> -  ];
> +  ] ++ lib.optional enableGlaxnimate "-DMOD_GLAXNIMATE=ON"; # Enable glaxnimate https://github.com/NixOS/nixpkgs/issues/209923;

```suggestion
  ] ++ lib.optional enableGlaxnimate "-DMOD_GLAXNIMATE=ON";
```
that is clear from the line already and I am not sure why we link the issue here which can be closed after this is merged.
