From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cool-retro-term 1.1.1 -> 1.2.0
Date: Mon, 03 Oct 2022 02:32:10 +0000
Message-ID: <191829.rc985343332@nixpkgs.nixlore.dev>
In-Reply-To: <191829.rc985146170@nixpkgs.nixlore.dev>
References: <191829@nixpkgs.nixlore.dev> <191829.rc985146170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829#discussion_r985343332
X-GitHub-Login: brendon-boldt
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

I'll make this change -- is there a style guide or formatter for nix lang, by the way?
