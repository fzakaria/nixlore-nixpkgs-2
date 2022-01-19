From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sniprun: init at 1.1.2
Date: Wed, 19 Jan 2022 17:52:41 +0000
Message-ID: <155682.rc788001985@nixpkgs.nixlore.dev>
In-Reply-To: <155682.patch.d8d6c4dabecd@nixpkgs.nixlore.dev>
References: <155682@nixpkgs.nixlore.dev> <155682.patch.d8d6c4dabecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155682#discussion_r788001985
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -536,6 +543,43 @@ self: super: {
> [...]
> +
> +        cargoSha256 = "sha256-1WbgnsjoFdvko6VRKY+IjafMNqvJvyIZCDk8I9GV3GM=";
> +
> +        nativeBuildInputs = [ makeWrapper ];
> +
> +        postInstall = ''
> +          wrapProgram $out/bin/sniprun \
> +            --prefix PATH ${lib.makeBinPath [ bashInteractive coreutils curl gnugrep gnused procps ]}

`sniprun` executable runs some shell scripts internally, and some of them are not executable (just run as a script).

So I add their runtime dependencies here so that the dependencies will be propagated to them.
