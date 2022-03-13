From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vte: respect the global systemdSupport flag
Date: Sun, 13 Mar 2022 03:32:33 +0000
Message-ID: <163859.rc825380688@nixpkgs.nixlore.dev>
In-Reply-To: <163859.rc825326894@nixpkgs.nixlore.dev>
References: <163859@nixpkgs.nixlore.dev> <163859.rc825326894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163859#discussion_r825380688
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -45,6 +46,8 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  mesonFlags = lib.optionals (!systemdSupport) [ "-D_systemd=false" ];

Sorry about that!  Still learning the nixpkgs coding style.  Latest push should fix this.  Thanks for the prompt review!
