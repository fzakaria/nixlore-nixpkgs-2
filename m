From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vte: respect the global systemdSupport flag
Date: Sat, 12 Mar 2022 17:18:06 +0000
Message-ID: <163859.rc825326894@nixpkgs.nixlore.dev>
In-Reply-To: <163859.patch.4d87b23116f0@nixpkgs.nixlore.dev>
References: <163859@nixpkgs.nixlore.dev> <163859.patch.4d87b23116f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163859#discussion_r825326894
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -45,6 +46,8 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  mesonFlags = lib.optionals (!systemdSupport) [ "-D_systemd=false" ];

Could you please move this under the inputs and put the list item on a separate line like with the inputs?
