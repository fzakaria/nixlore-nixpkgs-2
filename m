From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wezterm: fix build against rust 1.67, remove outdated checkFlags
Date: Sun, 19 Feb 2023 00:01:20 +0000
Message-ID: <216973.rc1111127131@nixpkgs.nixlore.dev>
In-Reply-To: <216973.patch.ba948164d35d@nixpkgs.nixlore.dev>
References: <216973@nixpkgs.nixlore.dev> <216973.patch.ba948164d35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216973#discussion_r1111127131
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -122,9 +123,7 @@ rustPlatform.buildRustPackage rec {
>      };
>      terminfo = runCommand "wezterm-terminfo"
>        {
> -        nativeBuildInputs = [
> -          ncurses
> -        ];
> +        nativeBuildInputs = [ ncurses ];

Can you revert this? Makes the diff unnecessarily bigger.
