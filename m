From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Thu, 16 Mar 2023 11:02:24 +0000
Message-ID: <221229.rc1138477063@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1138477063
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,383 @@
> [...]
> +, rustPlatform
> +, symlinkJoin
> +, writeShellScriptBin
> +, yarn
>  , CoreAudio
> -  # This little flag adds a huge number of dependencies, but we assume that
> -  # everyone wants Anki to draw plots with statistics by default.
> -, plotsSupport ? true

this used to pull in matplotlib, but grepping around in the repo, it looks like they don't use that anymore, so we can drop this.
