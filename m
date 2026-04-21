From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] POC: devShell interface
Date: Tue, 21 Apr 2026 01:40:38 +0000
Message-ID: <206728.rc3114563401@nixpkgs.nixlore.dev>
In-Reply-To: <206728.patch.628563aa5763@nixpkgs.nixlore.dev>
References: <206728@nixpkgs.nixlore.dev> <206728.patch.628563aa5763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206728#discussion_r3114563401
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/devShell.nix b/pkgs/stdenv/devShell.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +    # environment.sh exposes the environment, but no bash functions
> +    cp $inputDerivation $out/environment.sh
> +
> +    # TODO implement this and use it in the devShell command
> +    #      should this have a different name?
> +    # setup.sh loads the derivation-like environment variables and stdenv/setup.sh
> +    echo '# TODO' >$out/setup.sh

shouldn't need this because environment.sh will already have the results of running stdenv/setup.sh? Edit: oh, in this design environment.sh doesn't have the functions.
