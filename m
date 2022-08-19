From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: inject xdg-open into wrappers as $PATH suffix
Date: Fri, 19 Aug 2022 00:11:53 +0000
Message-ID: <181171.rc949695521@nixpkgs.nixlore.dev>
In-Reply-To: <181171.patch.e30465104b94@nixpkgs.nixlore.dev>
References: <181171@nixpkgs.nixlore.dev> <181171.patch.e30465104b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181171#discussion_r949695521
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avrdudess/default.nix b/pkgs/applications/misc/avrdudess/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation {
>      export LD_LIBRARY_PATH="${lib.makeLibraryPath [gtk2 mono]}"
>      # We need PATH from user env for xdg-open to find its tools, which
>      # typically depend on the currently running desktop environment.
> -    export PATH="${lib.makeBinPath [ avrdude xdg-utils ]}:\$PATH"
> +    export PATH="\$PATH:${lib.makeBinPath [ avrdude xdg-utils ]}"

`avrdude` should be moved back to the left of `\$PATH`
