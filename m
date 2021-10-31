From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sun, 31 Oct 2021 20:17:23 +0000
Message-ID: <141883.rc739870958@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc735003485@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc735003485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r739870958
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -0,0 +1,451 @@
> [...]
> +    set -o xtrace # debug
> +
> +    # debug
> +    echo "postInstall: pwd = $(pwd)"
> +    echo "postInstall: find mkspecs"
> +    find mkspecs
> +    echo "postInstall: find build/mkspecs"
> +    find build/mkspecs

With respect to the linked issue, the correct way to find the interpreter in a Nix build is `cat $NIX_CC/nix-support/dynamic-linker`. Is it worth it to upstream such a trivial patch, versus using `substituteInPlace`, when the solution doesn't generalize to other platforms anyway?
