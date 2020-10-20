From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add config to passthru
Date: Tue, 20 Oct 2020 07:56:32 +0000
Message-ID: <101100.rc508286757@nixpkgs.nixlore.dev>
In-Reply-To: <101100.patch.4b3322a09c6c@nixpkgs.nixlore.dev>
References: <101100@nixpkgs.nixlore.dev> <101100.patch.4b3322a09c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101100#discussion_r508286757
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -181,7 +181,7 @@ let
>      preferLocalBuild = true;
>  
>      buildInputs = [makeWrapper];
> -    passthru = { unwrapped = neovim; };
> +    passthru = { unwrapped = neovim; inherit neovimrcFile; };

Maybe just call this `configFile` in both cases? I don't feel very strongly about this though.
