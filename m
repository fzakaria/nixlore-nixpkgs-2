From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cool-retro-term 1.1.1 -> 1.2.0
Date: Mon, 03 Oct 2022 18:16:42 +0000
Message-ID: <191829.rc986090036@nixpkgs.nixlore.dev>
In-Reply-To: <191829.rc985146170@nixpkgs.nixlore.dev>
References: <191829@nixpkgs.nixlore.dev> <191829.rc985146170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829#discussion_r986090036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
> @@ -1,22 +1,21 @@
> [...]
> -  patchPhase = ''
> -    sed -i -e '/qmltermwidget/d' cool-retro-term.pro
> -  '';
> +  patches = [ ./use-system-qmltermwidget.patch ];
>  
> -  buildInputs = [ qtbase qtquick1 qmltermwidget qtquickcontrols qtgraphicaleffects ];
> +  buildInputs = [ qtbase qtquick1 qmltermwidget qtquickcontrols2
> +    qtgraphicaleffects ] ++ lib.optional stdenv.isDarwin qtquickcontrols;

https://github.com/nix-community/nixpkgs-fmt
