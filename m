From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: set default flag through alias
Date: Tue, 02 Jun 2020 16:47:21 +0000
Message-ID: <89368.rc434024462@nixpkgs.nixlore.dev>
In-Reply-To: <89368.patch.0e8230427b4a@nixpkgs.nixlore.dev>
References: <89368@nixpkgs.nixlore.dev> <89368.patch.0e8230427b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89368#discussion_r434024462
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
> @@ -30,10 +30,10 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  # set GZIP env variable to "-n" to stop gzip from adding timestamps
> +  # use flag "-n" to stop gzip from adding timestamps
>    # to archive headers: https://github.com/NixOS/nixpkgs/issues/86348
>    setupHook = writeText "setup-hook" ''
> -    export GZIP="-n"
> +    alias gzip="gzip -n"

are aliases exported to subprocesses like GZIP is?
