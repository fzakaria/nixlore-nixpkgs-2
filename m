From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go-modules/packages: Run unit tests under subdirs
Date: Tue, 31 May 2022 05:42:40 +0000
Message-ID: <173702.rc885221499@nixpkgs.nixlore.dev>
In-Reply-To: <173702.rc885067345@nixpkgs.nixlore.dev>
References: <173702@nixpkgs.nixlore.dev> <173702.rc885067345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173702#discussion_r885221499
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
> @@ -17,7 +17,19 @@ buildGoModule rec {
> [...]
>  
> -  checkFlags = [ "-short" ];
> +  # Disable tests as they require various workarounds for Linux
> +  # and Darwin.
> +  #
> +  # Linux & Darwin:
> +  # - Wants `.git` in source dir to test building a release (TestBuild)
> +  # - Tries to mutate $XDG_CONFIG_HOME on Linux and $HOME on Darwin (various)

done + brought back fortify fixes.
