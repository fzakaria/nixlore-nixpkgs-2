From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonfire-nvr: init at 0.7.6
Date: Fri, 22 Dec 2023 00:30:38 +0000
Message-ID: <243261.rc1434611593@nixpkgs.nixlore.dev>
In-Reply-To: <243261.patch.045220244eb3@nixpkgs.nixlore.dev>
References: <243261@nixpkgs.nixlore.dev> <243261.patch.045220244eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243261#discussion_r1434611593
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/moonfire-nvr/default.nix b/pkgs/misc/moonfire-nvr/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  buildInputs = [
> +    ncurses
> +    sqlite
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/ui
> +    ln -s ${ui} $out/lib/ui

sorry for the comment after this is merged, but how do you use the UI path that this creates?

For me, I have to specify `uiDir = "${pkgs.moonfire-nvr}/lib/ui/jhbw1r5q3vsp886vvg72wbgwaypp391x-moonfire-nvr-ui-0.7.7";` to get it to work.

This seems awkward and crucially like it is not a stable file path.

Is this a bug? But then I'm not sure how this was a bug as presumably this wasn't committed without being tried? :S
