From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wezterm: fix build against rust 1.67, remove outdated checkFlags
Date: Sun, 19 Feb 2023 22:53:36 +0000
Message-ID: <216973.rc1111337733@nixpkgs.nixlore.dev>
In-Reply-To: <216973.rc1111127131@nixpkgs.nixlore.dev>
References: <216973@nixpkgs.nixlore.dev> <216973.rc1111127131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216973#discussion_r1111337733
X-GitHub-Login: SuperSandro2000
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

I have put it into an extra commit together with some meta cleanup since I want to keep it. Diff size shouldn't be a problem when reviewing commit by commit.
