From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vifm: fix `:help` by pulling in `perl` to build depends
Date: Thu, 09 Feb 2023 00:07:00 +0000
Message-ID: <215272.rc1100817252@nixpkgs.nixlore.dev>
In-Reply-To: <215272.patch.afd204905e4c@nixpkgs.nixlore.dev>
References: <215272@nixpkgs.nixlore.dev> <215272.patch.afd204905e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215272#discussion_r1100817252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/vifm/default.nix b/pkgs/applications/file-managers/vifm/default.nix
> @@ -17,9 +18,14 @@ in stdenv.mkDerivation rec {
>      sha256 = "sha256-j+KBPr3Mz+ma7OArBdYqIJkVJdRrDM+67Dr2FMZlVog=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config makeWrapper ];
> +  nativeBuildInputs = [ perl pkg-config makeWrapper ];
>    buildInputs = [ ncurses libX11 util-linux file which groff ];

Wouldn't this need to go to buildInputs for patchshebang?
